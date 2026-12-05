[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$PackTomlUrl
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$script:PermanentPackTomlUrl = 'https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml'
$script:BootstrapSha256 = 'a8fbb24dc604278e97f4688e82d3d91a318b98efc08d5dbfcbcbcab6443d116c'
$managedFilesScript = Join-Path $PSScriptRoot 'KxCraft-ManagedFiles.ps1'
if (!(Test-Path -LiteralPath $managedFilesScript -PathType Leaf)) { [Console]::Error.WriteLine('KxCraft update blocked: managed-file safety helper is missing.'); exit 12 }
. $managedFilesScript

function Stop-Launch([string]$Message) {
    [Console]::Error.WriteLine("KxCraft update blocked: $Message")
    exit 12
}

function Invoke-KxProcessAndCheckExitCode([string]$FilePath, [string[]]$Arguments, [string]$WorkingDirectory, [string]$Description) {
    if (!(Test-Path -LiteralPath $FilePath -PathType Leaf)) { throw "$Description executable is missing: $FilePath" }
    if (!(Test-Path -LiteralPath $WorkingDirectory -PathType Container)) { throw "$Description working directory is missing: $WorkingDirectory" }
    $quotedArguments = @()
    foreach ($argument in $Arguments) {
        if ($null -eq $argument -or $argument.Contains('"')) { throw "$Description contains an invalid process argument." }
        if ($argument -match '\s') { $quotedArguments += ('"' + $argument + '"') }
        else { $quotedArguments += $argument }
    }
    $process = $null
    try {
        $process = Start-Process -FilePath $FilePath -ArgumentList ($quotedArguments -join ' ') -WorkingDirectory $WorkingDirectory -Wait -PassThru -NoNewWindow -ErrorAction Stop
    }
    catch {
        throw "$Description could not be started: $($_.Exception.Message)"
    }
    if ($null -eq $process) { throw "$Description did not return a process result." }
    $exitCode = [int]$process.ExitCode
    if ($exitCode -ne 0) { throw "$Description exited with code $exitCode." }
    return $exitCode
}

function Get-TomlString([string]$Text, [string]$Name) {
    $pattern = '(?m)^' + [regex]::Escape($Name) + '\s*=\s*"(?<value>(?:[^"\\]|\\.)*)"\s*$'
    $match = [regex]::Match($Text, $pattern)
    if (!$match.Success) { throw "Missing TOML string '$Name'." }
    $value = $match.Groups['value'].Value
    if ($value -match '\\(?!["\\nrt])') { throw "Unsupported TOML escape in '$Name'." }
    return $value.Replace('\"', '"').Replace('\\', '\').Replace('\n', "`n").Replace('\r', "`r").Replace('\t', "`t")
}

function Get-TomlBlocks([string]$Text) {
    return @([regex]::Split($Text, '(?m)^\[\[files\]\]\s*$') | Select-Object -Skip 1)
}

function Assert-KxCraftImmutableModUrl([string]$Url, [string]$Relative, [string]$Filename) {
    $downloadUrl = $null
    if (![Uri]::TryCreate($Url, [UriKind]::Absolute, [ref]$downloadUrl)) { throw "Invalid mod URL: $Relative" }
    if ($downloadUrl.Scheme -cne 'https' -or !$downloadUrl.IsDefaultPort -or
        ![string]::IsNullOrEmpty($downloadUrl.UserInfo) -or ![string]::IsNullOrEmpty($downloadUrl.Query) -or
        ![string]::IsNullOrEmpty($downloadUrl.Fragment)) {
        throw "Mod URL must be a clean HTTPS URL without credentials, query, or fragment: $Relative"
    }
    if ([IO.Path]::GetFileName($Filename) -cne $Filename -or $Filename -match '[<>:"/\\|?*]' -or
        $Filename -notmatch '\.jar$') {
        throw "Packwiz metadata contains an unsafe JAR filename: $Relative"
    }

    $path = [Uri]::UnescapeDataString($downloadUrl.AbsolutePath)
    switch ($downloadUrl.Host) {
        'raw.githubusercontent.com' {
            $pathMatch = [regex]::Match($path, '^/Francho2002/kxcraft/([0-9a-fA-F]{40})/binaries/mods/([^/]+\.jar)$')
            if (!$pathMatch.Success -or $pathMatch.Groups[2].Value -cne $Filename) {
                throw "GitHub source must be a full-commit KxCraft raw URL whose filename matches the Packwiz record: $Relative"
            }
        }
        'cdn.modrinth.com' {
            if ($path -notmatch '^/data/[A-Za-z0-9_-]+/versions/[A-Za-z0-9_-]+/[^/]+\.jar$') {
                throw "Modrinth source must use a version-pinned direct CDN file URL: $Relative"
            }
        }
        'edge.forgecdn.net' {
            if ($path -notmatch '^/files/[0-9]{1,4}/[0-9]{1,4}/[^/]+\.jar$') {
                throw "CurseForge source must use a file-ID-pinned direct CDN URL: $Relative"
            }
        }
        default {
            throw "Mod source host is not allowed: $($downloadUrl.Host)"
        }
    }
}

function Get-RelativeUri([Uri]$Base, [string]$Relative) {
    if ([string]::IsNullOrWhiteSpace($Relative) -or [Uri]::IsWellFormedUriString($Relative, [UriKind]::Absolute) -or $Relative -match '(^|/)\.\.(/|$)' -or $Relative.Contains('\')) {
        throw "Unsafe relative Packwiz path: $Relative"
    }
    $uri = [Uri]::new($Base, $Relative)
    if ($uri.Scheme -ne 'https') { throw "Packwiz resource is not HTTPS: $uri" }
    return $uri
}

function Get-LocalPath([string]$MinecraftDirectory, [string]$Relative) {
    if ([string]::IsNullOrWhiteSpace($Relative) -or [IO.Path]::IsPathRooted($Relative) -or $Relative.Contains('\') -or $Relative -match '(^|/)\.\.(/|$)') {
        throw "Unsafe installed path: $Relative"
    }
    $root = [IO.Path]::GetFullPath($MinecraftDirectory).TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
    $path = [IO.Path]::GetFullPath((Join-Path $root ($Relative.Replace('/', [IO.Path]::DirectorySeparatorChar))))
    if (!$path.StartsWith($root, [StringComparison]::OrdinalIgnoreCase)) { throw "Installed path escapes the Minecraft directory: $Relative" }
    return $path
}

function Get-RemoteBytes([Uri]$Uri) {
    if ($Uri.Scheme -ne 'https') { throw "Refusing non-HTTPS request: $Uri" }
    $handler = [Net.Http.HttpClientHandler]::new()
    $handler.AllowAutoRedirect = $true
    $client = [Net.Http.HttpClient]::new($handler)
    $client.Timeout = [TimeSpan]::FromSeconds(45)
    try {
        $response = $client.GetAsync($Uri).GetAwaiter().GetResult()
        try {
            if (!$response.IsSuccessStatusCode) { throw "HTTP $([int]$response.StatusCode) for $Uri" }
            if ($response.RequestMessage.RequestUri.Scheme -ne 'https') { throw "HTTPS request redirected to a non-HTTPS URI: $Uri" }
            return $response.Content.ReadAsByteArrayAsync().GetAwaiter().GetResult()
        } finally { $response.Dispose() }
    } finally {
        $client.Dispose()
        $handler.Dispose()
    }
}

function Get-Sha256Bytes([byte[]]$Bytes) {
    return [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($Bytes)).ToLowerInvariant()
}

function Get-StrictUtf8([byte[]]$Bytes) {
    return [Text.UTF8Encoding]::new($false, $true).GetString($Bytes)
}

function Test-KxCraftPack([string]$MinecraftDirectory, [Uri]$PackUri) {
    $packBytes = Get-RemoteBytes $PackUri
    $packText = Get-StrictUtf8 $packBytes
    if ((Get-TomlString $packText 'pack-format') -ne 'packwiz:1.1.0') { throw 'Unsupported Packwiz format.' }
    if ((Get-TomlString $packText 'minecraft') -ne '1.21.1' -or (Get-TomlString $packText 'neoforge') -ne '21.1.265') {
        throw 'Remote Minecraft/NeoForge versions do not match KxCraft.'
    }
    $indexFile = Get-TomlString $packText 'file'
    $expectedIndexHash = Get-TomlString $packText 'hash'
    if ((Get-TomlString $packText 'hash-format') -ne 'sha256' -or $expectedIndexHash -notmatch '^[0-9a-fA-F]{64}$') {
        throw 'Remote index does not have a valid SHA-256 pin.'
    }
    $indexUri = Get-RelativeUri $PackUri $indexFile
    $indexBytes = Get-RemoteBytes $indexUri
    if ((Get-Sha256Bytes $indexBytes) -ne $expectedIndexHash.ToLowerInvariant()) { throw 'Remote index SHA-256 does not match pack.toml.' }
    $indexText = Get-StrictUtf8 $indexBytes
    if ((Get-TomlString $indexText 'hash-format') -ne 'sha256') { throw 'Remote index hash-format is not sha256.' }
    $entries = Get-TomlBlocks $indexText
    $expectedMods = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $directFiles = [Collections.Generic.List[object]]::new()
    $managedFiles = @{}
    $serverListPreserved = $false

    foreach ($block in $entries) {
        $relative = Get-TomlString $block 'file'
        $expectedHash = Get-TomlString $block 'hash'
        if ($expectedHash -notmatch '^[0-9a-fA-F]{64}$') { throw "Invalid index hash for $relative" }
        $isMeta = $block -match '(?m)^metafile\s*=\s*true\s*$'
        if ($isMeta) {
            if ($relative -notmatch '^mods/[^/]+\.pw\.toml$') { throw "Non-mod metafile in client manifest: $relative" }
            $metadataUri = Get-RelativeUri $indexUri $relative
            $metadataBytes = Get-RemoteBytes $metadataUri
            if ((Get-Sha256Bytes $metadataBytes) -ne $expectedHash.ToLowerInvariant()) { throw "Mod metadata hash mismatch: $relative" }
            $metadataText = Get-StrictUtf8 $metadataBytes
            if ((Get-TomlString $metadataText 'side') -ne 'client') { throw "Non-client mod side in client manifest: $relative" }
            if ($metadataText -match '(?im)^\[update\]') { throw "Marketplace update source found: $relative" }
            if ((Get-TomlString $metadataText 'hash-format') -ne 'sha256') { throw "Mod file lacks a SHA-256 hash: $relative" }
            $downloadHash = Get-TomlString $metadataText 'hash'
            if ($downloadHash -notmatch '^[0-9a-fA-F]{64}$') { throw "Invalid mod SHA-256: $relative" }
            $downloadUrlText = Get-TomlString $metadataText 'url'
            $filename = Get-TomlString $metadataText 'filename'
            Assert-KxCraftImmutableModUrl $downloadUrlText $relative $filename
            $folder = [IO.Path]::GetDirectoryName($relative).Replace('\', '/')
            $installedRelative = if ($folder) { "$folder/$filename" } else { $filename }
            $installedPath = Get-LocalPath $MinecraftDirectory $installedRelative
            if (!(Test-Path -LiteralPath $installedPath -PathType Leaf)) { throw "Packwiz left required mod missing: $installedRelative" }
            $actualHash = (Get-FileHash -LiteralPath $installedPath -Algorithm SHA256).Hash.ToLowerInvariant()
            if ($actualHash -ne $downloadHash.ToLowerInvariant()) { throw "Installed mod failed SHA-256 verification: $installedRelative" }
            if ($managedFiles.ContainsKey($installedRelative)) { throw "Duplicate managed client mod path: $installedRelative" }
            $managedFiles[$installedRelative] = $downloadHash.ToLowerInvariant()
            [void]$expectedMods.Add([IO.Path]::GetFullPath($installedPath))
            continue
        }

        if ($relative -match '(^|/)(datapacks?|worlds?)(/|$)') { throw "Datapack/world payload forbidden in client pack: $relative" }
        $allowedConfig = $relative -match '^config/[^/]+(?:/[^/]+)*$'
        $allowedResource = $relative -match '^resourcepacks/[^/]+(?:/[^/]+)*$'
        $allowedShader = $relative -match '^shaderpacks/[^/]+\.zip$'
        $allowedFtbMap = $relative -match '^local/ftbchunks/data/[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}/[^/]+(?:/[^/]+)*$'
        $allowedDhMap = $relative -match '^local/Distant_Horizons_server_data/[A-Za-z0-9 +._-]+/[A-Za-z0-9@._-]+/DistantHorizons\.sqlite$'
        if ($relative -ne 'servers.dat' -and !($allowedConfig -or $allowedResource -or $allowedShader -or $allowedFtbMap -or $allowedDhMap)) {
            throw "Client payload is outside the approved mods/config/resourcepacks/shaderpacks/map-cache/servers.dat paths: $relative"
        }
        if ($relative -match '(^|/)(waypoints\.json|DistantHorizons\.sqlite-(wal|shm))$') { throw "Personal map metadata or a live SQLite sidecar is forbidden in client payload: $relative" }
        $localPath = Get-LocalPath $MinecraftDirectory $relative
        $preserve = $block -match '(?m)^preserve\s*=\s*true\s*$'
        if ($preserve -and $relative -eq 'servers.dat') { $serverListPreserved = $true }
        if (!$preserve) {
            if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { throw "Packwiz left required file missing: $relative" }
            $actualHash = (Get-FileHash -LiteralPath $localPath -Algorithm SHA256).Hash.ToLowerInvariant()
            if ($actualHash -ne $expectedHash.ToLowerInvariant()) { throw "Installed file failed SHA-256 verification: $relative" }
            if ($relative.StartsWith('resourcepacks/', [StringComparison]::Ordinal) -or $relative.StartsWith('shaderpacks/', [StringComparison]::Ordinal)) {
                if ($managedFiles.ContainsKey($relative)) { throw "Duplicate managed client pack path: $relative" }
                $managedFiles[$relative] = $expectedHash.ToLowerInvariant()
            }
        } elseif (!(Test-Path -LiteralPath $localPath -PathType Leaf)) {
            throw "Preserved first-install file is missing: $relative"
        }
        $directFiles.Add([pscustomobject]@{ path = $localPath; relative = $relative; preserve = $preserve })
    }

    if (!$serverListPreserved) { throw 'Client pack must include servers.dat with preserve=true.' }
    $clientConfig = Get-LocalPath $MinecraftDirectory 'config/kxcraft-client.json'
    if (!(Test-Path -LiteralPath $clientConfig -PathType Leaf)) { throw 'kxcraft-client.json is missing from the managed pack.' }
    $clientData = Get-Content -LiteralPath $clientConfig -Raw | ConvertFrom-Json
    $address = [string]$clientData.serverAddress
    $serverDatTool = Get-LocalPath $MinecraftDirectory 'config/kxcraft-serversdat.jar'
    if (!(Test-Path -LiteralPath $serverDatTool -PathType Leaf)) { throw 'Managed KxCraft servers.dat utility is missing.' }
    if (@($directFiles | Where-Object { $_.relative -eq 'config/kxcraft-serversdat.jar' }).Count -ne 1) { throw 'servers.dat utility is not pinned by the current index.' }
    return [pscustomobject]@{ ServerAddress = $address; ManagedFiles = $managedFiles }
}

$minecraftDirectory = $env:INST_MC_DIR
$java = $env:INST_JAVA
if ([string]::IsNullOrWhiteSpace($minecraftDirectory) -or [string]::IsNullOrWhiteSpace($java)) { Stop-Launch 'Prism did not provide INST_MC_DIR and INST_JAVA.' }
$minecraftDirectory = [IO.Path]::GetFullPath($minecraftDirectory)
if ($PackTomlUrl -cne $script:PermanentPackTomlUrl) { Stop-Launch 'Only the permanent KxCraft Packwiz URL is accepted.' }
$packUri = $null
if (![Uri]::TryCreate($PackTomlUrl, [UriKind]::Absolute, [ref]$packUri) -or $packUri.Scheme -ne 'https') { Stop-Launch 'A public HTTPS Packwiz URL is not configured.' }
$bootstrap = Join-Path $PSScriptRoot 'packwiz-installer-bootstrap.jar'
if (!(Test-Path -LiteralPath $bootstrap -PathType Leaf)) { Stop-Launch 'Official Packwiz bootstrap JAR is missing from the Prism instance.' }
$bootstrapHash = (Get-FileHash -LiteralPath $bootstrap -Algorithm SHA256).Hash.ToLowerInvariant()
if ($bootstrapHash -ne $script:BootstrapSha256) { Stop-Launch 'Packwiz bootstrap hash does not match the pinned official v0.0.3 artifact.' }

try {
    $bootstrapArguments = @('-jar', $bootstrap, '-g', '-s', 'client', $packUri.AbsoluteUri)
    $null = Invoke-KxProcessAndCheckExitCode -FilePath $java -Arguments $bootstrapArguments -WorkingDirectory $minecraftDirectory -Description 'Packwiz bootstrap'

    $packState = Test-KxCraftPack $minecraftDirectory $packUri
    $serverAddress = [string]$packState.ServerAddress
    if (![string]::IsNullOrWhiteSpace($serverAddress)) {
        $serverDatTool = Get-LocalPath $minecraftDirectory 'config/kxcraft-serversdat.jar'
        $serversDat = Get-LocalPath $minecraftDirectory 'servers.dat'
        $serverDataArguments = @('-jar', $serverDatTool, '--file', $serversDat, '--address', $serverAddress)
        $null = Invoke-KxProcessAndCheckExitCode -FilePath $java -Arguments $serverDataArguments -WorkingDirectory $minecraftDirectory -Description 'KxCraft servers.dat update'
        if (!(Test-Path -LiteralPath $serversDat -PathType Leaf)) { throw 'servers.dat is absent after the managed update.' }
        Write-Output 'KxCraft mod/config/resourcepack/shaderpack/map-cache hashes are current; the managed server entry is updated. Minecraft may start.'
    } else {
        Write-Output 'KxCraft mod/config/resourcepack/shaderpack/map-cache hashes are current. No public server address is configured; servers.dat was left untouched.'
    }
    Update-KxManagedFileState $minecraftDirectory $packUri.AbsoluteUri $packState.ManagedFiles
    Write-Output 'Obsolete unchanged KxCraft-managed mods/resourcepacks/shaderpacks were removed; modified or ambiguous files are preserved and block launch.'
} catch {
    Stop-Launch $_.Exception.Message
}
