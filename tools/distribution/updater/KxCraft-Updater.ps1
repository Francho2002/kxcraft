[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$PackTomlUrl,
    [Parameter(Mandatory = $true)]
    [string]$MinecraftDirectory,
    [Parameter(Mandatory = $true)]
    [string]$ExpectedPackSha256,
    [Parameter(Mandatory = $true)]
    [int]$ExpectedModCount,
    [ValidateRange(0, 60000)]
    [int]$NetworkBudgetMilliseconds = 5000,
    [switch]$UseAuthenticatedOfflineState,
    [string]$BootstrapRunId = '',
    [int]$BootstrapHttpRequests = 0,
    [long]$BootstrapHttpBytes = 0,
    [ValidateRange(0, 60000)]
    [long]$BootstrapHttpWaitMilliseconds = 0,
    [long]$BootstrapElapsedMilliseconds = 0
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$script:KxHttpTimeoutMilliseconds = 45000
$script:KxHttpMaxRetriesPerRequest = 2
$script:KxHttpGlobalRetryBudget = 12
$script:KxHttpGlobalRetriesUsed = 0
$script:KxHttpRetryDelayMilliseconds = @(1000, 2000)
$script:KxHttpDeadlineUtc = [DateTime]::UtcNow.AddMilliseconds($NetworkBudgetMilliseconds)
$script:KxHttpRequestCount = 0
$script:KxHttpBytesReceived = 0L
$script:KxHttpWaitMilliseconds = 0.0
$script:KxPackwizRunCount = 0
$script:KxContentHttpRequestCount = 0
$script:KxContentHttpBytesReceived = 0L
$script:KxContentHttpWaitMilliseconds = 0.0
$script:KxLocalIntegrityVerificationMilliseconds = 0.0
$script:KxPrelaunchStartUtc = [DateTime]::UtcNow.AddMilliseconds(-[Math]::Max(0, $BootstrapElapsedMilliseconds))
$script:KxPrelaunchRunId = if ($BootstrapRunId -match '^[0-9a-fA-F]{32}$') { $BootstrapRunId.ToLowerInvariant() } else { [Guid]::NewGuid().ToString('N') }
$script:KxUpdaterVersion = '1.0.8'
$script:KxBootstrapManifestCacheReady = $false
$script:KxCurrentStage = 'startup'
$script:KxCurrentRemoteContext = [pscustomobject]@{ Stage = 'startup'; Url = '(not applicable)' }
$script:KxRollbackStatus = 'not-started'
$script:KxFastStateRelativePath = '.kxcraft/prelaunch/fast-state.json'
$script:KxPendingUpdateRelativePath = '.kxcraft/prelaunch/update-in-progress.json'
$script:KxPublishedBootstrapSha256 = '5e50a9de2d8118c0b7f1148a4778050f461c12a8279b94b63f6c99ed3d3c4946'
$script:KxPreviousMigratedBootstrapSha256 = 'afa2641e5b4d1090f258490da72f22bc5b1cd2c9a8f724f4f4f1b7d37a962ae1'
$script:KxNewBootstrapSha256 = 'ae567a134e03c7c47322a06c1c556f350ae50e97c7ebd06a7f7f429fb5920a09'
$script:KxNewBootstrapPlaceholder = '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'
$script:KxOptionsPlaceholder = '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'
$script:BootstrapSha256 = 'a8fbb24dc604278e97f4688e82d3d91a318b98efc08d5dbfcbcbcab6443d116c'
$script:InstallerSha256 = 'c9f646908d340d84773948a9a7d98bc1dae250d35e1016dc6e2b8459760b5598'
$script:KxContentManifestUrl = 'https://francho2002.github.io/kxcraft/updater/content/manifest.json'
$script:KxUpdaterManifestUrl = 'https://francho2002.github.io/kxcraft/updater/manifest.json'
$script:KxContentTrustedPublicKeyCspBase64 = 'BgIAAACkAABSU0ExAAwAAAEAAQDVrdlpxrI2oXoq+UeXGeQ9a6ZCUBQCzZeUVC+LuuAEWkxhow3Wh2j3ONqSmRjMXEYahLTiarUlusmPKKyxnbieAlxrqb5R6NMNaf+YSVvttw6sTs2o0lFm1Q3oWAwtjfw65vG4QNd/YNmJDTDT2zMS/mnvBArpRz5uR7+fa8b4zeitHOwCatpxDPX1J0lgTJ0ZiLh7ntAlUQc2yvuFvGkO+d4yC0xH1yvdKmszkFKDokAeRWXYOLPL3oQSev1Dkv8jJdDls+21v7NxwJOQMKO0V62V8GMVrGvyYLgp2SWUfDNSjdYRMMHe4DLGtK4ybLmUbOR1IeFN47LtJHsYd7HTYpyAifziHRJuzwbW11lrY7eXs11TTm6UDw86iaY7djcDXb/GSvVYQ+FtKoZMuZikzUgCvOi1+bdPnG6cz2oKen8WL8xiVojAX6tCifGp9RkBjpS2H3rdJdqUFPuwh7AMgfbWmwYMkWmELl8ZZgfeBwEBGQzDp3NQsBz3SimpO7k='
$script:KxUpdaterTrustedPublicKeyCspBase64 = $script:KxContentTrustedPublicKeyCspBase64
$managedFilesScript = Join-Path $PSScriptRoot 'KxCraft-ManagedFiles.ps1'
if (!(Test-Path -LiteralPath $managedFilesScript -PathType Leaf)) { [Console]::Error.WriteLine('KxCraft update blocked: managed-file safety helper is missing.'); exit 12 }
. $managedFilesScript

function ConvertTo-KxReportSafeText([string]$Value) {
    return [Regex]::Replace([string]$Value, '[\r\n\x00-\x1f]+', ' ')
}

function Set-KxUpdaterStage([string]$Stage, [string]$Url = '(not applicable)') {
    $script:KxCurrentStage = $Stage
    $script:KxCurrentRemoteContext = [pscustomobject]@{ Stage = $Stage; Url = $Url }
}

function Write-KxUpdaterFailureReport([string]$Message) {
    $rootValue = if (![string]::IsNullOrWhiteSpace($MinecraftDirectory)) { $MinecraftDirectory } else { $env:INST_MC_DIR }
    if ([string]::IsNullOrWhiteSpace($rootValue)) { return $null }
    try {
        $root = [IO.Path]::GetFullPath($rootValue)
        if (!(Test-Path -LiteralPath $root -PathType Container)) { return $null }
        $rootItem = Get-Item -LiteralPath $root -Force
        if (($rootItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { return $null }
        $directory = Join-Path $root 'crash-reports'
        if (!(Test-Path -LiteralPath $directory)) { [IO.Directory]::CreateDirectory($directory) | Out-Null }
        $directoryItem = Get-Item -LiteralPath $directory -Force
        if (!$directoryItem.PSIsContainer -or (($directoryItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { return $null }
        $context = $script:KxCurrentRemoteContext
        $stage = if ($context -and $context.Stage) { [string]$context.Stage } else { [string]$script:KxCurrentStage }
        $url = if ($context -and $context.Url) { [string]$context.Url } else { '(not applicable)' }
        $stamp = [DateTime]::UtcNow.ToString('yyyy-MM-dd_HH.mm.ss.fff')
        $path = Join-Path $directory ("kxcraft-updater-1.0.8-$stamp.txt")
        $lines = @(
            'KxCraft Updater 1.0.8 pre-launch failure',
            ('UTC: ' + [DateTime]::UtcNow.ToString('o')),
            'Minecraft launch: BLOCKED',
            ('Stage: ' + (ConvertTo-KxReportSafeText $stage)),
            ('URL: ' + (ConvertTo-KxReportSafeText $url)),
            ('Cause: ' + (ConvertTo-KxReportSafeText $Message)),
            ('Rollback: ' + (ConvertTo-KxReportSafeText ([string]$script:KxRollbackStatus)))
        )
        [IO.File]::WriteAllText($path, (($lines -join [Environment]::NewLine) + [Environment]::NewLine), [Text.UTF8Encoding]::new($false))
        return $path
    } catch { return $null }
}

function Stop-Launch([string]$Message) {
    $report = Write-KxUpdaterFailureReport $Message
    if ($report) { [Console]::Error.WriteLine("KxCraft update blocked: $Message Report: $report") }
    else { [Console]::Error.WriteLine("KxCraft update blocked: $Message") }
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

try { Add-Type -AssemblyName System.Net.Http -ErrorAction Stop }
catch { Stop-Launch 'Windows HTTP support (System.Net.Http) could not be loaded.' }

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

function Get-KxOfficialShaderName([string]$MarkerText) {
    $name = ([string]$MarkerText).Trim()
    if ($name -cnotmatch '^[^/\\:*?"<>|\x00-\x1f]{1,180}\.zip$' -or $name -match '[ .]$' -or $name -in @('.', '..')) {
        throw 'Packwiz official-shader marker must contain exactly one safe shaderpack ZIP filename.'
    }
    return $name
}

function Get-RelativeUri([Uri]$Base, [string]$Relative) {
    if ([string]::IsNullOrWhiteSpace($Relative) -or [Uri]::IsWellFormedUriString($Relative, [UriKind]::Absolute) -or $Relative -match '(^|/)\.\.(/|$)' -or $Relative.Contains('\')) {
        throw "Unsafe relative Packwiz path: $Relative"
    }
    $uri = [Uri]::new($Base, $Relative)
    if ($uri.Scheme -ne 'https') { throw "Packwiz resource is not HTTPS: $uri" }
    return $uri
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
            $pathMatch = [regex]::Match($path, '^/Francho2002/kxcraft/([0-9a-fA-F]{40})/binaries/mods/(?:((?:0|[1-9]\d*)\.(?:0|[1-9]\d*)\.(?:0|[1-9]\d*)(?:-(?:(?:0|[1-9]\d*|\d*[A-Za-z-][0-9A-Za-z-]*)(?:\.(?:0|[1-9]\d*|\d*[A-Za-z-][0-9A-Za-z-]*))*))?(?:\+[0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*)?)/)?([^/]+\.jar)$')
            if (!$pathMatch.Success -or $pathMatch.Groups[3].Value -cne $Filename) {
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
        'mediafilez.forgecdn.net' {
            $pathMatch = [regex]::Match($path, '^/files/[0-9]{1,4}/[0-9]{1,4}/([^/]+\.jar)$')
            if (!$pathMatch.Success -or $pathMatch.Groups[1].Value -cne $Filename) {
                throw "CurseForge mirror source must use a file-ID-pinned direct URL whose filename matches the Packwiz record: $Relative"
            }
        }
        default {
            throw "Mod source host is not allowed: $($downloadUrl.Host)"
        }
    }
}

function Assert-KxCraftImmutableShaderUrl([string]$Url, [string]$Relative, [string]$Filename) {
    $downloadUrl = $null
    if (![Uri]::TryCreate($Url, [UriKind]::Absolute, [ref]$downloadUrl)) { throw "Invalid shader URL: $Relative" }
    if ($downloadUrl.Scheme -cne 'https' -or !$downloadUrl.IsDefaultPort -or
        ![string]::IsNullOrEmpty($downloadUrl.UserInfo) -or ![string]::IsNullOrEmpty($downloadUrl.Query) -or
        ![string]::IsNullOrEmpty($downloadUrl.Fragment)) {
        throw "Shader URL must be a clean HTTPS URL without credentials, query, or fragment: $Relative"
    }
    if ([IO.Path]::GetFileName($Filename) -cne $Filename -or $Filename -match '[<>:"/\\|?*]' -or
        $Filename -notmatch '\.zip$') {
        throw "Packwiz shader metadata contains an unsafe ZIP filename: $Relative"
    }

    $path = [Uri]::UnescapeDataString($downloadUrl.AbsolutePath)
    if ($downloadUrl.Host -cne 'cdn.modrinth.com') { throw "Shader source host is not allowed: $($downloadUrl.Host)" }
    $match = [regex]::Match($path, '^/data/[A-Za-z0-9_-]+/versions/[A-Za-z0-9_-]+/(?<filename>[^/]+\.zip)$')
    if (!$match.Success -or $match.Groups['filename'].Value -cne $Filename) {
        throw "Modrinth shader source must be a version-pinned direct CDN URL whose filename matches Packwiz metadata: $Relative"
    }
}

function Assert-KxCraftImmutablePaxiResourcePackUrl([string]$Url, [string]$Relative, [string]$Filename) {
    $downloadUrl = $null
    if (![Uri]::TryCreate($Url, [UriKind]::Absolute, [ref]$downloadUrl)) { throw "Invalid Paxi resource-pack URL: $Relative" }
    if ($downloadUrl.Scheme -cne 'https' -or !$downloadUrl.IsDefaultPort -or
        ![string]::IsNullOrEmpty($downloadUrl.UserInfo) -or ![string]::IsNullOrEmpty($downloadUrl.Query) -or
        ![string]::IsNullOrEmpty($downloadUrl.Fragment)) {
        throw "Paxi resource-pack URL must be clean HTTPS without credentials, query, or fragment: $Relative"
    }
    Test-KxManagedRelativePath ("config/paxi/resourcepacks/" + $Filename)
    $path = [Uri]::UnescapeDataString($downloadUrl.AbsolutePath)
    switch ($downloadUrl.Host) {
        'cdn.modrinth.com' {
            if ($path -cnotmatch '^/data/[A-Za-z0-9_-]+/versions/[A-Za-z0-9_-]+/[^/]+\.zip$') {
                throw "Modrinth resource pack must use a version-pinned direct CDN ZIP URL: $Relative"
            }
        }
        { $_ -in @('edge.forgecdn.net','mediafilez.forgecdn.net') } {
            if ($path -cnotmatch '^/files/[0-9]{1,4}/[0-9]{1,4}/[^/]+\.zip$') {
                throw "CurseForge resource pack must use a file-ID-pinned direct CDN ZIP URL: $Relative"
            }
        }
        'raw.githubusercontent.com' {
            $pathMatch = [regex]::Match($path, '^/Francho2002/kxcraft/[0-9a-fA-F]{40}/distribution-v1/updater/content/payloads/paxi/resourcepacks/(?<filename>[^/]+\.zip)$')
            if (!$pathMatch.Success -or $pathMatch.Groups['filename'].Value -cne $Filename) {
                throw "KxCraft resource-pack source must be an immutable full-commit raw URL with a matching filename: $Relative"
            }
        }
        default { throw "Paxi resource-pack source host is not allowed: $($downloadUrl.Host)" }
    }
}

function Get-KxCraftPackwizPaxiResourcePackMetadata([byte[]]$MetadataBytes, [string]$Relative, [string]$ExpectedMetadataSha256) {
    if ($Relative -cnotmatch '^config/paxi/resourcepacks/[^/]+\.zip\.pw\.toml$') {
        throw "Paxi resource-pack metafile path is outside the supported Packwiz contract: $Relative"
    }
    if ($ExpectedMetadataSha256 -cnotmatch '^[0-9a-fA-F]{64}$' -or
        (Get-Sha256Bytes $MetadataBytes) -cne $ExpectedMetadataSha256.ToLowerInvariant()) {
        throw "Paxi resource-pack metadata SHA-256 mismatch: $Relative"
    }
    $metadataText = Get-StrictUtf8 $MetadataBytes
    if ($metadataText -match '(?im)^\[update\]') { throw "Marketplace update sources are not allowed in Paxi resource-pack metadata: $Relative" }
    $downloadMatch = [regex]::Matches($metadataText, '(?m)^\[download\]\s*$')
    if ($downloadMatch.Count -ne 1) { throw "Paxi resource-pack metadata must have exactly one [download] section: $Relative" }
    $downloadStart = $downloadMatch[0].Index + $downloadMatch[0].Length
    $rootText = $metadataText.Substring(0, $downloadMatch[0].Index)
    $downloadText = $metadataText.Substring($downloadStart)
    foreach ($field in @('name','filename','side')) {
        if ([regex]::Matches($rootText, '(?m)^' + [regex]::Escape($field) + '\s*=').Count -ne 1) {
            throw "Paxi resource-pack metadata must contain exactly one root '$field' value: $Relative"
        }
    }
    foreach ($field in @('url','hash-format','hash')) {
        if ([regex]::Matches($downloadText, '(?m)^' + [regex]::Escape($field) + '\s*=').Count -ne 1) {
            throw "Paxi resource-pack metadata must contain exactly one [download] '$field' value: $Relative"
        }
    }
    $name = Get-TomlString $rootText 'name'
    if ([string]::IsNullOrWhiteSpace($name) -or $name.Length -gt 160) { throw "Paxi resource-pack metadata has an invalid name: $Relative" }
    if ((Get-TomlString $rootText 'side') -cne 'client') { throw "Paxi resource-pack metadata must be client-only: $Relative" }
    $filename = Get-TomlString $rootText 'filename'
    Test-KxManagedRelativePath ("config/paxi/resourcepacks/" + $filename)
    if ($Relative -cne "config/paxi/resourcepacks/$filename.pw.toml") {
        throw "Paxi resource-pack filename does not match its Packwiz metafile path: $Relative"
    }
    $url = Get-TomlString $downloadText 'url'
    Assert-KxCraftImmutablePaxiResourcePackUrl $url $Relative $filename
    $hashFormat = Get-TomlString $downloadText 'hash-format'
    $hash = Get-TomlString $downloadText 'hash'
    if (($hashFormat -ceq 'sha256' -and $hash -cnotmatch '^[0-9a-fA-F]{64}$') -or
        ($hashFormat -ceq 'sha512' -and $hash -cnotmatch '^[0-9a-fA-F]{128}$') -or
        $hashFormat -cnotin @('sha256','sha512')) {
        throw "Paxi resource-pack metadata must pin the ZIP with SHA-256 or SHA-512: $Relative"
    }
    return [pscustomobject]@{ Name=$name; Filename=$filename; Url=$url; HashFormat=$hashFormat; Hash=$hash.ToLowerInvariant() }
}

function Get-KxCraftPackwizShaderMetadata([byte[]]$MetadataBytes, [string]$Relative, [string]$ExpectedMetadataSha256) {
    if ($Relative -notmatch '^shaderpacks/[^/]+\.zip\.pw\.toml$') { throw "Shader metafile path is outside the supported Packwiz contract: $Relative" }
    if ($ExpectedMetadataSha256 -cnotmatch '^[0-9a-fA-F]{64}$' -or (Get-Sha256Bytes $MetadataBytes) -cne $ExpectedMetadataSha256.ToLowerInvariant()) {
        throw "Shader metadata SHA-256 mismatch: $Relative"
    }
    $metadataText = Get-StrictUtf8 $MetadataBytes
    if ($metadataText -match '(?im)^\[update\]') { throw "Marketplace update sources are not allowed in shader metadata: $Relative" }
    foreach ($field in @('side', 'filename', 'url', 'hash-format', 'hash')) {
        if ([regex]::Matches($metadataText, '(?m)^' + [regex]::Escape($field) + '\s*=').Count -ne 1) {
            throw "Shader metadata must contain exactly one '$field' value: $Relative"
        }
    }
    if ((Get-TomlString $metadataText 'side') -cne 'client') { throw "Shader metadata must be client-only: $Relative" }
    $filename = Get-TomlString $metadataText 'filename'
    if ($Relative -cne "shaderpacks/$filename.pw.toml") { throw "Shader metadata filename does not match its Packwiz path: $Relative" }
    $url = Get-TomlString $metadataText 'url'
    Assert-KxCraftImmutableShaderUrl $url $Relative $filename
    $hashFormat = Get-TomlString $metadataText 'hash-format'
    $hash = Get-TomlString $metadataText 'hash'
    if ($hashFormat -cne 'sha256' -or $hash -cnotmatch '^[0-9a-fA-F]{64}$') { throw "Shader metadata must pin the downloaded ZIP with SHA-256: $Relative" }
    return [pscustomobject]@{ Filename = $filename; Url = $url; Sha256 = $hash.ToLowerInvariant() }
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

function Get-KxHttpFailureClassification([Exception]$Exception) {
    $pending = New-Object 'System.Collections.Generic.Stack[System.Exception]'
    $typeNames = New-Object 'System.Collections.Generic.List[string]'
    if ($null -ne $Exception) { $pending.Push($Exception) }
    $hasTransientFailure = $false
    $transientCategory = $null
    $permanentCategory = $null
    $tlsFailure = $false
    $visited = 0

    while ($pending.Count -gt 0 -and $visited -lt 64) {
        $current = $pending.Pop()
        if ($null -eq $current) { continue }
        $visited++
        $typeName = $current.GetType().FullName
        if (!$typeNames.Contains($typeName)) { $typeNames.Add($typeName) }
        if ($current.InnerException) { $pending.Push($current.InnerException) }
        if ($current -is [AggregateException]) {
            foreach ($inner in $current.InnerExceptions) { if ($inner) { $pending.Push($inner) } }
        }

        if ($current -is [System.Security.Authentication.AuthenticationException] -or
            $current -is [System.Security.Cryptography.CryptographicException]) {
            $tlsFailure = $true
            continue
        }

        if ($current -is [Net.WebException]) {
            $webStatus = $current.Status.ToString()
            if ($webStatus -in @('TrustFailure', 'SecureChannelFailure')) {
                $tlsFailure = $true
            } elseif ($webStatus -in @('ConnectFailure', 'ConnectionClosed', 'KeepAliveFailure', 'NameResolutionFailure', 'ProxyNameResolutionFailure', 'ReceiveFailure', 'SendFailure', 'Timeout', 'RequestCanceled', 'ConnectionLimit', 'PipelineFailure', 'ProxyFailure', 'Truncated')) {
                $hasTransientFailure = $true
                if (!$transientCategory) { $transientCategory = "transport ($webStatus)" }
            } else {
                if (!$permanentCategory) { $permanentCategory = "non-retryable WebException status $webStatus" }
            }
            continue
        }

        if ($current -is [Net.Http.HttpRequestException]) {
            $requestErrorProperty = $current.GetType().GetProperty('HttpRequestError')
            $requestError = $null
            if ($requestErrorProperty) {
                $requestError = [string]$requestErrorProperty.GetValue($current, $null)
                if ($requestError -ceq 'SecureConnectionError') {
                    $tlsFailure = $true
                    continue
                }
            }
            $statusCode = $null
            if ($current.Data.Contains('KxHttpStatusCode')) {
                $statusCode = [int]$current.Data['KxHttpStatusCode']
            } else {
                $statusProperty = $current.GetType().GetProperty('StatusCode')
                if ($statusProperty) {
                    $statusValue = $statusProperty.GetValue($current, $null)
                    if ($null -ne $statusValue) { $statusCode = [int]$statusValue }
                }
            }
            if ($null -ne $statusCode) {
                if ($statusCode -in @(500, 502, 503, 504)) {
                    $hasTransientFailure = $true
                    if (!$transientCategory) { $transientCategory = "temporary HTTP status $statusCode" }
                } else {
                    if (!$permanentCategory) { $permanentCategory = "permanent HTTP status $statusCode" }
                }
            } else {
                if ($requestError -in @('NameResolutionError', 'ConnectionError', 'ResponseEnded')) {
                    $hasTransientFailure = $true
                    if (!$transientCategory) { $transientCategory = "HTTP transport failure ($requestError)" }
                } elseif ($requestError -and $requestError -cne 'Unknown') {
                    if (!$permanentCategory) { $permanentCategory = "non-retryable HTTP request error $requestError" }
                }
            }
            continue
        }

        if ($current -is [OperationCanceledException]) {
            $hasTransientFailure = $true
            if (!$transientCategory) { $transientCategory = 'request timeout or cancellation' }
            continue
        }
        if ($current -is [TimeoutException]) {
            $hasTransientFailure = $true
            if (!$transientCategory) { $transientCategory = 'request timeout' }
            continue
        }
        if ($current -is [Net.Sockets.SocketException]) {
            $socketCode = $current.SocketErrorCode.ToString()
            if ($socketCode -in @('ConnectionAborted', 'ConnectionReset', 'HostDown', 'HostNotFound', 'Interrupted', 'NetworkDown', 'NetworkReset', 'NetworkUnreachable', 'OperationAborted', 'Shutdown', 'TimedOut', 'TryAgain', 'WouldBlock')) {
                $hasTransientFailure = $true
                if (!$transientCategory -or $transientCategory -ceq 'HTTP transport failure') { $transientCategory = "transport socket error $socketCode" }
            } else {
                if (!$permanentCategory) { $permanentCategory = "non-retryable socket error $socketCode" }
            }
            continue
        }
        if ($current -is [IO.IOException]) {
            $hasTransientFailure = $true
            if (!$transientCategory) { $transientCategory = 'HTTP response transport/read failure' }
        }
    }

    if ($tlsFailure) {
        return [pscustomobject]@{ Transient = $false; Category = 'TLS/certificate authentication failure'; ExceptionTypes = @($typeNames.ToArray()) }
    }
    if ($permanentCategory) {
        return [pscustomobject]@{ Transient = $false; Category = $permanentCategory; ExceptionTypes = @($typeNames.ToArray()) }
    }
    if ($hasTransientFailure) {
        return [pscustomobject]@{ Transient = $true; Category = $transientCategory; ExceptionTypes = @($typeNames.ToArray()) }
    }
    $fallbackType = if ($Exception) { $Exception.GetType().FullName } else { 'unknown exception' }
    return [pscustomobject]@{ Transient = $false; Category = "non-retryable failure ($fallbackType)"; ExceptionTypes = @($typeNames.ToArray()) }
}

function Get-KxRemainingRoutineBudgetMilliseconds {
    if ($null -eq $script:KxHttpDeadlineUtc) { return [int]::MaxValue }
    return [int][Math]::Floor(($script:KxHttpDeadlineUtc - [DateTime]::UtcNow).TotalMilliseconds)
}

function New-KxRemoteHttpClient([int]$TimeoutMilliseconds = 45000) {
    $handler = [Net.Http.HttpClientHandler]::new()
    $handler.AllowAutoRedirect = $true
    $client = [Net.Http.HttpClient]::new($handler)
    $client.Timeout = [TimeSpan]::FromMilliseconds([double][Math]::Max(1, [Math]::Min($script:KxHttpTimeoutMilliseconds, $TimeoutMilliseconds)))
    return $client
}

function Get-KxHttpResponseBytes([Net.Http.HttpContent]$Content) {
    return $Content.ReadAsByteArrayAsync().GetAwaiter().GetResult()
}

function Get-RemoteBytes {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [Uri]$Uri,
        [Parameter(Mandatory = $true)]
        [string]$Phase
    )

    if ($Uri.Scheme -ne 'https') { throw "Refusing non-HTTPS request: $Uri" }
    Set-KxUpdaterStage $Phase $Uri.AbsoluteUri
    $maximumAttempts = [int]$script:KxHttpMaxRetriesPerRequest + 1
    for ($attempt = 1; $attempt -le $maximumAttempts; $attempt++) {
        $client = $null
        $response = $null
        $bytes = $null
        $attemptError = $null
        $timer = [Diagnostics.Stopwatch]::StartNew()
        try {
            $remainingBudget = Get-KxRemainingRoutineBudgetMilliseconds
            if ($remainingBudget -le 0) { throw [Net.WebException]::new('Global routine pre-launch network budget expired.', [Net.WebExceptionStatus]::Timeout) }
            $timeout = [Math]::Min([int]$script:KxHttpTimeoutMilliseconds, [int]$remainingBudget)
            $script:KxHttpRequestCount++
            $client = New-KxRemoteHttpClient -TimeoutMilliseconds $timeout
            $response = $client.GetAsync($Uri).GetAwaiter().GetResult()
            if (!$response.IsSuccessStatusCode) {
                $statusCode = [int]$response.StatusCode
                if ($statusCode -in @(500, 502, 503, 504)) {
                    $httpException = [Net.Http.HttpRequestException]::new("Temporary HTTP status $statusCode.")
                    $httpException.Data['KxHttpStatusCode'] = $statusCode
                    throw $httpException
                }
                $httpException = [Net.Http.HttpRequestException]::new("Permanent HTTP status $statusCode for $Uri.")
                $httpException.Data['KxHttpStatusCode'] = $statusCode
                throw $httpException
            }
            if ($response.RequestMessage.RequestUri.Scheme -ne 'https') {
                throw [InvalidOperationException]::new("HTTPS request redirected to a non-HTTPS URI: $Uri")
            }
            $bytes = Get-KxHttpResponseBytes $response.Content
            $script:KxHttpBytesReceived += [long]$bytes.Length
        } catch {
            $attemptError = $_.Exception
        } finally {
            $timer.Stop()
            if (!(Get-Variable -Name KxHttpWaitMilliseconds -Scope Script -ErrorAction SilentlyContinue)) { $script:KxHttpWaitMilliseconds = 0.0 }
            $script:KxHttpWaitMilliseconds += $timer.Elapsed.TotalMilliseconds
            if ($response) { $response.Dispose() }
            if ($client) { $client.Dispose() }
        }

        if ($null -eq $attemptError) { return $bytes }
        $failure = Get-KxHttpFailureClassification $attemptError
        $durationMs = [Math]::Round($timer.Elapsed.TotalMilliseconds).ToString([Globalization.CultureInfo]::InvariantCulture)
        $typeChain = [string]::Join(' > ', [string[]]$failure.ExceptionTypes)
        $hasRequestRetryAvailable = $attempt -le [int]$script:KxHttpMaxRetriesPerRequest
        $hasGlobalRetryAvailable = [int]$script:KxHttpGlobalRetriesUsed -lt [int]$script:KxHttpGlobalRetryBudget

        $remainingAfterFailure = Get-KxRemainingRoutineBudgetMilliseconds
        if ($failure.Transient -and $hasRequestRetryAvailable -and $hasGlobalRetryAvailable -and $remainingAfterFailure -gt 0) {
            $script:KxHttpGlobalRetriesUsed++
            $delayIndex = [Math]::Min($attempt - 1, $script:KxHttpRetryDelayMilliseconds.Count - 1)
            $delayMs = [Math]::Min([int]$script:KxHttpRetryDelayMilliseconds[$delayIndex], [Math]::Max(0, $remainingAfterFailure - 50))
            $message = "KxCraft HTTP retry: phase=$Phase; url=$($Uri.AbsoluteUri); attempt=$attempt/$maximumAttempts; durationMs=$durationMs; cause=$($failure.Category); exceptionTypes=$typeChain; globalRetry=$($script:KxHttpGlobalRetriesUsed)/$($script:KxHttpGlobalRetryBudget); waitMs=$delayMs"
            Write-Warning $message
            if ($delayMs -gt 0) { Start-Sleep -Milliseconds $delayMs }
            continue
        }

        $stopReason = if (!$failure.Transient) {
            'no se reintentó porque el fallo no es un error transitorio de transporte'
        } elseif (!$hasRequestRetryAvailable) {
            "se agotaron los $($script:KxHttpMaxRetriesPerRequest) reintentos permitidos para esta solicitud"
        } else {
            "se agotó el presupuesto global de $($script:KxHttpGlobalRetryBudget) reintentos"
        }
        Write-Warning "KxCraft HTTP failure: phase=$Phase; url=$($Uri.AbsoluteUri); attempt=$attempt/$maximumAttempts; durationMs=$durationMs; cause=$($failure.Category); exceptionTypes=$typeChain; $stopReason"
        throw [InvalidOperationException]::new("No se pudo completar la solicitud HTTPS durante '$Phase' a '$($Uri.AbsoluteUri)' en el intento $attempt/$maximumAttempts. Causa: $($failure.Category); $stopReason.", $attemptError)
    }
}

function Get-Sha256Bytes([byte[]]$Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($Bytes))).Replace('-', '').ToLowerInvariant() }
    finally { $sha.Dispose() }
}

function Test-KxJavaExecutable([string]$Candidate) {
    if ([string]::IsNullOrWhiteSpace($Candidate)) { return $false }
    try {
        $candidatePath = [IO.Path]::GetFullPath($Candidate.Trim())
        $fileName = [IO.Path]::GetFileName($candidatePath)
        if ($fileName -ine 'java.exe' -and $fileName -ine 'javaw.exe') { return $false }
        return (Test-Path -LiteralPath $candidatePath -PathType Leaf)
    }
    catch {
        return $false
    }
}

function Resolve-KxJavaExecutable([string]$MinecraftDirectory, [string]$EnvironmentValue) {
    if (Test-KxJavaExecutable $EnvironmentValue) {
        return [IO.Path]::GetFullPath($EnvironmentValue.Trim())
    }

    # Prism Launcher documents INST_JAVA as the selected Java binary. Some
    # launcher builds can nevertheless expose the data directory here. The
    # instance.cfg JavaPath is the local, instance-specific fallback.
    $instanceDirectory = Split-Path -Parent $MinecraftDirectory
    $instanceConfigPath = Join-Path $instanceDirectory 'instance.cfg'
    if (Test-Path -LiteralPath $instanceConfigPath -PathType Leaf) {
        $configuredJava = $null
        foreach ($line in [IO.File]::ReadAllLines($instanceConfigPath)) {
            if ($line.StartsWith('JavaPath=', [StringComparison]::Ordinal)) {
                $configuredJava = $line.Substring('JavaPath='.Length).Trim()
            }
        }
        if (Test-KxJavaExecutable $configuredJava) {
            [Console]::Error.WriteLine('KxCraft: Prism INST_JAVA was not an executable file; using this instance''s JavaPath.')
            return [IO.Path]::GetFullPath($configuredJava)
        }
    }

    # Prism 11 can expose its data root as INST_JAVA in some launch contexts.
    # Resolve the bundled Java 21 runtime from that root, APPDATA, or the
    # standard Prism instance layout without embedding an owner-specific path.
    $prismRoots = @()
    if (![string]::IsNullOrWhiteSpace($EnvironmentValue)) {
        try {
            $environmentRoot = [IO.Path]::GetFullPath($EnvironmentValue.Trim())
            if (Test-Path -LiteralPath $environmentRoot -PathType Container) { $prismRoots += $environmentRoot }
        } catch { }
    }
    if (![string]::IsNullOrWhiteSpace($env:APPDATA)) {
        $prismRoots += (Join-Path $env:APPDATA 'PrismLauncher')
    }
    $instancesDirectory = Split-Path -Parent $instanceDirectory
    $layoutRoot = Split-Path -Parent $instancesDirectory
    if (![string]::IsNullOrWhiteSpace($layoutRoot)) { $prismRoots += $layoutRoot }
    $seenRoots = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    foreach ($root in $prismRoots) {
        if (![string]::IsNullOrWhiteSpace($root)) {
            try { $root = [IO.Path]::GetFullPath($root) } catch { continue }
            if (!$seenRoots.Add($root)) { continue }
            $managedJava = Join-Path $root 'java\java-runtime-delta\bin\java.exe'
            if (Test-KxJavaExecutable $managedJava) {
                [Console]::Error.WriteLine('KxCraft: Prism did not supply an executable Java path; using Prism-managed Java 21 runtime-delta.')
                return [IO.Path]::GetFullPath($managedJava)
            }
        }
    }

    throw 'Prism did not provide a usable Java executable; instance.cfg has no valid JavaPath and the Prism-managed Java 21 runtime-delta was not found.'
}

function Get-Sha256File([string]$Path) {
    $sha = [Security.Cryptography.SHA256]::Create()
    $stream = [IO.File]::OpenRead($Path)
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() }
    finally { $stream.Dispose(); $sha.Dispose() }
}

function Get-Sha512File([string]$Path) {
    $sha = [Security.Cryptography.SHA512]::Create()
    $stream = [IO.File]::OpenRead($Path)
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() }
    finally { $stream.Dispose(); $sha.Dispose() }
}

function Get-KxSha256ForPackwizSha512([string]$Url, [string]$ExpectedSha512, [string]$Relative, [string]$Filename, [ValidateSet('mod','paxi-resourcepack')][string]$Kind = 'mod') {
    if ($Kind -ceq 'paxi-resourcepack') { Assert-KxCraftImmutablePaxiResourcePackUrl $Url $Relative $Filename }
    else { Assert-KxCraftImmutableModUrl $Url $Relative $Filename }
    $request = [Net.HttpWebRequest]::Create([Uri]$Url)
    $request.Method = 'GET'
    $request.AllowAutoRedirect = $false
    $request.ProtocolVersion = [Version]'1.1'
    $request.Timeout = 30000
    $request.ReadWriteTimeout = 30000
    $request.UserAgent = 'KxCraft-Updater/1.0.8'
    $expectedUri = [Uri]$Url
    $response = $null
    $input = $null
    $sha256 = [Security.Cryptography.SHA256]::Create()
    $sha512 = [Security.Cryptography.SHA512]::Create()
    try {
        $response = $request.GetResponse()
        if ([int]$response.StatusCode -ne 200) { throw "SHA-512 verification download for $Relative returned HTTP $([int]$response.StatusCode)." }
        if ($response.ResponseUri.Scheme -cne 'https' -or $response.ResponseUri.AbsoluteUri -cne $expectedUri.AbsoluteUri) {
            throw "SHA-512 verification download redirected or changed origin: $Relative."
        }
        $maximumBytes = 268435456L
        if ($response.ContentLength -gt $maximumBytes) { throw "SHA-512 verification download exceeds the 256 MiB limit: $Relative." }
        $input = $response.GetResponseStream()
        $buffer = New-Object byte[] 65536
        $total = 0L
        while (($read = $input.Read($buffer, 0, $buffer.Length)) -gt 0) {
            $total += $read
            if ($total -gt $maximumBytes) { throw "SHA-512 verification download exceeds the 256 MiB limit: $Relative." }
            [void]$sha256.TransformBlock($buffer, 0, $read, $buffer, 0)
            [void]$sha512.TransformBlock($buffer, 0, $read, $buffer, 0)
        }
        $empty = New-Object byte[] 0
        [void]$sha256.TransformFinalBlock($empty, 0, 0)
        [void]$sha512.TransformFinalBlock($empty, 0, 0)
        if ($total -lt 1) { throw "SHA-512 verification download was empty: $Relative." }
        $actualSha512 = ([BitConverter]::ToString($sha512.Hash)).Replace('-', '').ToLowerInvariant()
        if ($actualSha512 -cne $ExpectedSha512.ToLowerInvariant()) { throw "Packwiz SHA-512 mismatch for $Relative." }
        return ([BitConverter]::ToString($sha256.Hash)).Replace('-', '').ToLowerInvariant()
    } finally {
        if ($input) { $input.Dispose() }
        if ($response) { $response.Dispose() }
        $sha256.Dispose()
        $sha512.Dispose()
    }
}

function Get-StrictUtf8([byte[]]$Bytes) {
    return [Text.UTF8Encoding]::new($false, $true).GetString($Bytes)
}

function Get-KxCraftReleaseGate([Uri]$PackUri, [string]$Phase) {
    $gateUri = [Uri]::new($PackUri, 'release.json')
    $gateBytes = Get-RemoteBytes -Uri $gateUri -Phase ($Phase + '.release-json')
    $gate = Get-StrictUtf8 $gateBytes | ConvertFrom-Json -ErrorAction Stop
    if (!(Test-KxJsonHasProperties $gate @('schemaVersion','state','packTomlUrl','packTomlSha256','modCount')) -or
        $gate.schemaVersion -ne 1 -or [string]$gate.state -cne 'PUBLISHED') {
        throw 'KxCraft release gate is absent, malformed, or not published.'
    }
    if ([string]$gate.packTomlUrl -cne $PackUri.AbsoluteUri) {
        throw 'KxCraft release gate points at a different Packwiz manifest.'
    }
    $expectedPackHash = ([string]$gate.packTomlSha256).ToLowerInvariant()
    if ($expectedPackHash -notmatch '^[0-9a-f]{64}$') {
        throw 'KxCraft release gate does not pin pack.toml with SHA-256.'
    }
    $expectedModCount = 0
    if (![int]::TryParse([string]$gate.modCount, [ref]$expectedModCount) -or $expectedModCount -lt 1 -or $expectedModCount -gt 512) {
        throw 'KxCraft release gate must declare a valid expected mod count.'
    }
    $packBytes = Get-RemoteBytes -Uri $PackUri -Phase ($Phase + '.pack-toml')
    if ((Get-Sha256Bytes $packBytes) -ne $expectedPackHash) {
        throw 'pack.toml SHA-256 does not match the published release gate.'
    }
    return [pscustomobject]@{ Uri = $gateUri; PackTomlSha256 = $expectedPackHash; ModCount = $expectedModCount }
}

function Test-KxCraftManifestDownloadUris([string]$MinecraftDirectory, [Uri]$PackUri, [byte[]]$PackTomlBytes = $null) {
    $packBytes = if ($null -ne $PackTomlBytes) { $PackTomlBytes } else { Get-RemoteBytes -Uri $PackUri -Phase 'preflight.pack-toml' }
    $packText = Get-StrictUtf8 $packBytes
    if ((Get-TomlString $packText 'pack-format') -ne 'packwiz:1.1.0' -or
        (Get-TomlString $packText 'minecraft') -ne '1.21.1' -or
        (Get-TomlString $packText 'neoforge') -ne '21.1.265') {
        throw 'Pack manifest format or Minecraft/NeoForge version is not supported by this KxCraft instance.'
    }
    $indexFile = Get-TomlString $packText 'file'
    $indexHash = Get-TomlString $packText 'hash'
    if ((Get-TomlString $packText 'hash-format') -ne 'sha256' -or $indexHash -notmatch '^[0-9a-fA-F]{64}$') { throw 'Pack index lacks a SHA-256 pin.' }
    $indexUri = Get-RelativeUri $PackUri $indexFile
    $indexBytes = Get-RemoteBytes -Uri $indexUri -Phase 'preflight.pack-index'
    if ((Get-Sha256Bytes $indexBytes) -ne $indexHash.ToLowerInvariant()) { throw 'Pack index SHA-256 does not match pack.toml.' }
    $indexText = Get-StrictUtf8 $indexBytes
    if ((Get-TomlString $indexText 'hash-format') -ne 'sha256') { throw 'Pack index hash-format is not sha256.' }
    $modCount = 0
    $seenPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $managedFiles = @{}
    $managedUrls = @{}
    $shaderPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $paxiResourcePackPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $paxiResourcePackCount = 0
    $officialShaderName = ''
    $officialMarkerCount = 0
    foreach ($block in (Get-TomlBlocks $indexText)) {
        $relative = Get-TomlString $block 'file'
        $hash = Get-TomlString $block 'hash'
        if ($hash -notmatch '^[0-9a-fA-F]{64}$') { throw "Invalid Packwiz index hash: $relative" }
        if (!$seenPaths.Add($relative)) { throw "Duplicate Packwiz index path: $relative" }
        if ($block -match '(?m)^metafile\s*=\s*true\s*$') {
            if ($relative -match '^shaderpacks/[^/]+\.zip\.pw\.toml$') {
                if ($block -match '(?m)^preserve\s*=\s*true\s*$') { throw "Packwiz shader metadata must be updater-managed, not preserved: $relative" }
                $metadataUri = Get-RelativeUri $indexUri $relative
                $metadataBytes = Get-RemoteBytes -Uri $metadataUri -Phase ("preflight.shader-metafile:$relative")
                $shaderMetadata = Get-KxCraftPackwizShaderMetadata $metadataBytes $relative $hash
                $installedRelative = 'shaderpacks/' + $shaderMetadata.Filename
                if ($shaderPaths.Count -ge 32) { throw 'Packwiz shaderpack inventory exceeds the supported limit.' }
                if ($managedFiles.ContainsKey($installedRelative)) { throw "Duplicate managed shader path: $installedRelative" }
                [void]$shaderPaths.Add($installedRelative)
                $managedFiles[$installedRelative] = $shaderMetadata.Sha256
                $managedUrls[$installedRelative] = $shaderMetadata.Url
                continue
            }
            if ($relative -cmatch '^config/paxi/resourcepacks/[^/]+\.zip\.pw\.toml$') {
                if ($block -match '(?m)^preserve\s*=\s*true\s*$') { throw "Packwiz Paxi resource-pack metadata must be updater-managed, not preserved: $relative" }
                $metadataUri = Get-RelativeUri $indexUri $relative
                $metadataBytes = Get-RemoteBytes -Uri $metadataUri -Phase ("preflight.paxi-resourcepack-metafile:$relative")
                $paxiMetadata = Get-KxCraftPackwizPaxiResourcePackMetadata $metadataBytes $relative $hash
                $installedRelative = 'config/paxi/resourcepacks/' + $paxiMetadata.Filename
                if ($paxiResourcePackCount -ge 128) { throw 'Packwiz Paxi resource-pack inventory exceeds the supported limit.' }
                if (!$paxiResourcePackPaths.Add($installedRelative) -or $managedFiles.ContainsKey($installedRelative)) { throw "Duplicate managed Paxi resource-pack path: $installedRelative" }
                $managedSha256 = $null
                if ($paxiMetadata.HashFormat -ceq 'sha256') {
                    $managedSha256 = $paxiMetadata.Hash
                } else {
                    $localPack = Get-LocalPath $MinecraftDirectory $installedRelative
                    Assert-KxManagedParentDirectories $MinecraftDirectory $installedRelative
                    if ((Test-Path -LiteralPath $localPack -PathType Leaf) -and (Get-Sha512File $localPack) -ceq $paxiMetadata.Hash) {
                        $managedSha256 = Get-Sha256File $localPack
                    } else {
                        $managedSha256 = Get-KxSha256ForPackwizSha512 $paxiMetadata.Url $paxiMetadata.Hash $relative $paxiMetadata.Filename 'paxi-resourcepack'
                    }
                }
                $managedFiles[$installedRelative] = $managedSha256
                $managedUrls[$installedRelative] = $paxiMetadata.Url
                $paxiResourcePackCount++
                continue
            }
            if ($relative -notmatch '^mods/[^/]+\.pw\.toml$') { throw "Non-mod metafile in client manifest: $relative" }
            $metadataUri = Get-RelativeUri $indexUri $relative
            $metadataBytes = Get-RemoteBytes -Uri $metadataUri -Phase ("preflight.mod-metafile:$relative")
            if ((Get-Sha256Bytes $metadataBytes) -ne $hash.ToLowerInvariant()) { throw "Mod metadata SHA-256 mismatch: $relative" }
            $metadataText = Get-StrictUtf8 $metadataBytes
            if ((Get-TomlString $metadataText 'side') -ne 'client' -or $metadataText -match '(?im)^\[update\]') { throw "Non-client or marketplace-backed mod metadata: $relative" }
            $filename = Get-TomlString $metadataText 'filename'
            if ($relative -cne "mods/$filename.pw.toml") { throw "Mod metafile filename does not match its index path: $relative" }
            $downloadUrl = Get-TomlString $metadataText 'url'
            Assert-KxCraftImmutableModUrl $downloadUrl $relative $filename
            $metadataHashFormat = Get-TomlString $metadataText 'hash-format'
            $metadataHash = Get-TomlString $metadataText 'hash'
            $managedSha256 = $null
            if ($metadataHashFormat -ceq 'sha256' -and $metadataHash -match '^[0-9a-fA-F]{64}$') {
                $managedSha256 = $metadataHash.ToLowerInvariant()
            } elseif ($metadataHashFormat -ceq 'sha512' -and $metadataHash -match '^[0-9a-fA-F]{128}$') {
                $localJar = Get-LocalPath $MinecraftDirectory "mods/$filename"
                if ((Test-Path -LiteralPath $localJar -PathType Leaf) -and (Get-Sha512File $localJar) -ceq $metadataHash.ToLowerInvariant()) {
                    $managedSha256 = Get-Sha256File $localJar
                } else {
                    $managedSha256 = Get-KxSha256ForPackwizSha512 $downloadUrl $metadataHash $relative $filename
                }
            } else {
                throw "Mod metafile has an unsupported hash format or invalid digest: $relative"
            }
            $installedRelative = "mods/$filename"
            if ($managedFiles.ContainsKey($installedRelative)) { throw "Duplicate managed client mod path: $installedRelative" }
            $managedFiles[$installedRelative] = $managedSha256
            $managedUrls[$installedRelative] = $downloadUrl
            $modCount++
            continue
        }
        if ($relative -ceq 'config/kxcraft-official-shader.txt') {
            if ($block -match '(?m)^preserve\s*=\s*true\s*$') { throw 'The Packwiz official-shader marker must be updater-managed, not preserved.' }
            if ($block -match '(?m)^hash-format\s*=\s*"(?!sha256")[^"]+"\s*$') { throw 'The official-shader marker must use the index SHA-256 format.' }
            $markerUri = Get-RelativeUri $indexUri $relative
            $markerBytes = Get-RemoteBytes -Uri $markerUri -Phase 'preflight.official-shader-marker'
            if ((Get-Sha256Bytes $markerBytes) -cne $hash.ToLowerInvariant()) { throw 'Packwiz official-shader marker hash does not match the index.' }
            $officialShaderName = Get-KxOfficialShaderName (Get-StrictUtf8 $markerBytes)
            $managedFiles[$relative] = $hash.ToLowerInvariant()
            $managedUrls[$relative] = $markerUri.AbsoluteUri
            $officialMarkerCount++
            continue
        }
        if ($relative -match '^shaderpacks/[^/]+\.zip$') {
            if ($block -match '(?m)^preserve\s*=\s*true\s*$') { throw "Packwiz shaderpack must be managed, not preserved: $relative" }
            if ($block -match '(?m)^hash-format\s*=\s*"(?!sha256")[^"]+"\s*$') { throw "Packwiz shaderpack must use the index SHA-256 format: $relative" }
            if ($shaderPaths.Count -ge 32) { throw 'Packwiz shaderpack inventory exceeds the supported limit.' }
            if (!$shaderPaths.Add($relative) -or $managedFiles.ContainsKey($relative)) { throw "Duplicate managed shader path: $relative" }
            $managedFiles[$relative] = $hash.ToLowerInvariant()
            $managedUrls[$relative] = (Get-RelativeUri $indexUri $relative).AbsoluteUri
            continue
        }
        if ($relative -cmatch '^config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip$') {
            if ($block -match '(?m)^preserve\s*=\s*true\s*$' -or $block -match '(?m)^hash-format\s*=\s*"(?!sha256")[^"]+"\s*$') {
                throw "Packwiz direct Paxi resource pack must use managed index SHA-256 semantics: $relative"
            }
            if ($paxiResourcePackCount -ge 128 -or !$paxiResourcePackPaths.Add($relative) -or $managedFiles.ContainsKey($relative)) {
                throw "Duplicate or excessive Packwiz Paxi resource-pack path: $relative"
            }
            $managedFiles[$relative] = $hash.ToLowerInvariant()
            $managedUrls[$relative] = (Get-RelativeUri $indexUri $relative).AbsoluteUri
            $paxiResourcePackCount++
            continue
        }
        if ($relative -match '^mods/[^/]+\.jar$' -and $block -match '(?m)^preserve\s*=\s*true\s*$') {
            $managedFiles[$relative] = $hash.ToLowerInvariant()
            $managedUrls[$relative] = '(preseeded local file; Packwiz does not download it)'
            $modCount++
            continue
        }
        throw "Packwiz direct entry is outside the updater's managed mod/shader contract: $relative"
    }
    if ($modCount -lt 1 -or $modCount -gt 512) { throw "Packwiz client mod inventory has an invalid size: $modCount." }
    if ($officialMarkerCount -ne 1 -or $shaderPaths.Count -lt 1 -or !$shaderPaths.Contains('shaderpacks/' + $officialShaderName)) { throw 'Packwiz must provide one official-shader marker that names exactly one managed shaderpack ZIP.' }
    return [pscustomobject]@{ ModCount = $modCount; ModMetafiles = @((Get-TomlBlocks $indexText) | Where-Object { (Get-TomlString $_ 'file') -match '^mods/[^/]+\.pw\.toml$' }).Count; ShaderMetafiles = @((Get-TomlBlocks $indexText) | Where-Object { (Get-TomlString $_ 'file') -match '^shaderpacks/[^/]+\.zip\.pw\.toml$' }).Count; PaxiResourcePackMetafiles=@((Get-TomlBlocks $indexText) | Where-Object { (Get-TomlString $_ 'file') -cmatch '^config/paxi/resourcepacks/[^/]+\.zip\.pw\.toml$' }).Count; PaxiResourcePackCount=$paxiResourcePackCount; PackTomlSha256 = (Get-Sha256Bytes $packBytes); PackIndexUri=$indexUri; ManagedFiles = $managedFiles; ManagedUrls=$managedUrls; OfficialShaderName=$officialShaderName; ShaderCount=$shaderPaths.Count }
}

function Test-KxCraftPack([string]$MinecraftDirectory, [Uri]$PackUri) {
    $packBytes = Get-RemoteBytes -Uri $PackUri -Phase 'post-packwiz.pack-toml'
    $packTomlSha256 = Get-Sha256Bytes $packBytes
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
    $indexBytes = Get-RemoteBytes -Uri $indexUri -Phase 'post-packwiz.pack-index'
    if ((Get-Sha256Bytes $indexBytes) -ne $expectedIndexHash.ToLowerInvariant()) { throw 'Remote index SHA-256 does not match pack.toml.' }
    $indexText = Get-StrictUtf8 $indexBytes
    if ((Get-TomlString $indexText 'hash-format') -ne 'sha256') { throw 'Remote index hash-format is not sha256.' }
    $entries = Get-TomlBlocks $indexText
    $expectedMods = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $managedFiles = @{}
    $seenModPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $seenPackPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $shaderPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $paxiResourcePackPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $paxiResourcePackCount = 0
    $officialShaderName = ''
    $officialMarkerCount = 0

    foreach ($block in $entries) {
        $relative = Get-TomlString $block 'file'
        $expectedHash = Get-TomlString $block 'hash'
        if ($expectedHash -notmatch '^[0-9a-fA-F]{64}$') { throw "Invalid index hash for $relative" }
        if (!$seenPackPaths.Add($relative)) { throw "Duplicate Packwiz index path: $relative" }
        $isMeta = $block -match '(?m)^metafile\s*=\s*true\s*$'
        if ($isMeta) {
            if ($relative -match '^shaderpacks/[^/]+\.zip\.pw\.toml$') {
                if ($block -match '(?m)^preserve\s*=\s*true\s*$') { throw "Packwiz shader metadata must be updater-managed, not preserved: $relative" }
                $metadataUri = Get-RelativeUri $indexUri $relative
                $metadataBytes = Get-RemoteBytes -Uri $metadataUri -Phase ("post-packwiz.shader-metafile:$relative")
                $shaderMetadata = Get-KxCraftPackwizShaderMetadata $metadataBytes $relative $expectedHash
                $installedRelative = 'shaderpacks/' + $shaderMetadata.Filename
                if ($shaderPaths.Count -ge 32 -or $shaderPaths.Contains($installedRelative)) { throw "Duplicate or excessive Packwiz shaderpack path: $installedRelative" }
                $installedPath = Get-LocalPath $MinecraftDirectory $installedRelative
                if (!(Test-Path -LiteralPath $installedPath -PathType Leaf)) { throw "Packwiz left required shaderpack missing: $installedRelative" }
                $shaderItem = Get-Item -LiteralPath $installedPath -Force
                if (($shaderItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Packwiz shaderpack became a reparse point: $installedRelative" }
                $actualShaderHash = Get-Sha256File $installedPath
                if ($actualShaderHash -cne $shaderMetadata.Sha256) { throw "Installed shaderpack failed its metadata SHA-256: $installedRelative" }
                [void]$shaderPaths.Add($installedRelative)
                $managedFiles[$installedRelative] = $actualShaderHash
                continue
            }
            if ($relative -cmatch '^config/paxi/resourcepacks/[^/]+\.zip\.pw\.toml$') {
                if ($block -match '(?m)^preserve\s*=\s*true\s*$') { throw "Packwiz Paxi resource-pack metadata must be updater-managed, not preserved: $relative" }
                $metadataUri = Get-RelativeUri $indexUri $relative
                $metadataBytes = Get-RemoteBytes -Uri $metadataUri -Phase ("post-packwiz.paxi-resourcepack-metafile:$relative")
                $paxiMetadata = Get-KxCraftPackwizPaxiResourcePackMetadata $metadataBytes $relative $expectedHash
                $installedRelative = 'config/paxi/resourcepacks/' + $paxiMetadata.Filename
                if ($paxiResourcePackCount -ge 128 -or !$paxiResourcePackPaths.Add($installedRelative) -or $managedFiles.ContainsKey($installedRelative)) {
                    throw "Duplicate or excessive Packwiz Paxi resource-pack path: $installedRelative"
                }
                Test-KxManagedRelativePath $installedRelative
                Assert-KxManagedParentDirectories $MinecraftDirectory $installedRelative
                $installedPath = Get-LocalPath $MinecraftDirectory $installedRelative
                if (!(Test-Path -LiteralPath $installedPath -PathType Leaf)) { throw "Packwiz left required Paxi resource pack missing: $installedRelative" }
                $resourcePackItem = Get-Item -LiteralPath $installedPath -Force
                if (($resourcePackItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Packwiz Paxi resource pack became a reparse point: $installedRelative" }
                $actualResourcePackHash = Get-Sha256File $installedPath
                if ($paxiMetadata.HashFormat -ceq 'sha256' -and $actualResourcePackHash -cne $paxiMetadata.Hash) {
                    throw "Installed Paxi resource pack failed its metadata SHA-256: $installedRelative"
                }
                if ($paxiMetadata.HashFormat -ceq 'sha512' -and (Get-Sha512File $installedPath) -cne $paxiMetadata.Hash) {
                    throw "Installed Paxi resource pack failed its metadata SHA-512: $installedRelative"
                }
                $managedFiles[$installedRelative] = $actualResourcePackHash.ToLowerInvariant()
                $paxiResourcePackCount++
                continue
            }
            if ($relative -notmatch '^mods/[^/]+\.pw\.toml$') { throw "Non-mod metafile in client manifest: $relative" }
            $metadataUri = Get-RelativeUri $indexUri $relative
            $metadataBytes = Get-RemoteBytes -Uri $metadataUri -Phase ("post-packwiz.mod-metafile:$relative")
            if ((Get-Sha256Bytes $metadataBytes) -ne $expectedHash.ToLowerInvariant()) { throw "Mod metadata hash mismatch: $relative" }
            $metadataText = Get-StrictUtf8 $metadataBytes
            if ((Get-TomlString $metadataText 'side') -ne 'client') { throw "Non-client mod side in client manifest: $relative" }
            if ($metadataText -match '(?im)^\[update\]') { throw "Marketplace update source found: $relative" }
            $downloadHashFormat = Get-TomlString $metadataText 'hash-format'
            $downloadHash = Get-TomlString $metadataText 'hash'
            if (($downloadHashFormat -ceq 'sha256' -and $downloadHash -notmatch '^[0-9a-fA-F]{64}$') -or
                ($downloadHashFormat -ceq 'sha512' -and $downloadHash -notmatch '^[0-9a-fA-F]{128}$') -or
                $downloadHashFormat -cnotin @('sha256','sha512')) { throw "Invalid mod hash: $relative" }
            $filename = Get-TomlString $metadataText 'filename'
            if ($relative -cne "mods/$filename.pw.toml") { throw "Mod metafile filename does not match its index path: $relative" }
            Assert-KxCraftImmutableModUrl (Get-TomlString $metadataText 'url') $relative $filename
            $folder = [IO.Path]::GetDirectoryName($relative).Replace('\', '/')
            $installedRelative = if ($folder) { "$folder/$filename" } else { $filename }
            if (!$seenModPaths.Add($installedRelative)) { throw "Duplicate managed client mod path: $installedRelative" }
            $installedPath = Get-LocalPath $MinecraftDirectory $installedRelative
            if (!(Test-Path -LiteralPath $installedPath -PathType Leaf)) { throw "Packwiz left required mod missing: $installedRelative" }
            $actualHash = Get-Sha256File $installedPath
            if ($downloadHashFormat -ceq 'sha256' -and $actualHash -cne $downloadHash.ToLowerInvariant()) { throw "Installed mod failed SHA-256 verification: $installedRelative" }
            if ($downloadHashFormat -ceq 'sha512' -and (Get-Sha512File $installedPath) -cne $downloadHash.ToLowerInvariant()) { throw "Installed mod failed SHA-512 verification: $installedRelative" }
            if ($managedFiles.ContainsKey($installedRelative)) { throw "Duplicate managed client mod path: $installedRelative" }
            $managedFiles[$installedRelative] = $actualHash.ToLowerInvariant()
            [void]$expectedMods.Add([IO.Path]::GetFullPath($installedPath))
            continue
        }

        if ($relative -ceq 'config/kxcraft-official-shader.txt') {
            if ($block -match '(?m)^preserve\s*=\s*true\s*$' -or $block -match '(?m)^hash-format\s*=\s*"(?!sha256")[^"]+"\s*$') { throw 'Packwiz official-shader marker is not using managed index SHA-256 semantics.' }
            $markerPath = Get-LocalPath $MinecraftDirectory $relative
            if (!(Test-Path -LiteralPath $markerPath -PathType Leaf)) { throw 'Packwiz left the official-shader marker missing.' }
            $markerItem = Get-Item -LiteralPath $markerPath -Force
            if (($markerItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Packwiz official-shader marker became a reparse point.' }
            $markerBytes = [IO.File]::ReadAllBytes($markerPath)
            if ((Get-Sha256Bytes $markerBytes) -cne $expectedHash.ToLowerInvariant()) { throw 'Installed official-shader marker failed SHA-256 verification.' }
            $officialShaderName = Get-KxOfficialShaderName (Get-StrictUtf8 $markerBytes)
            $managedFiles[$relative] = $expectedHash.ToLowerInvariant()
            $officialMarkerCount++
            continue
        }

        if ($relative -match '^shaderpacks/[^/]+\.zip$') {
            if ($block -match '(?m)^preserve\s*=\s*true\s*$' -or $block -match '(?m)^hash-format\s*=\s*"(?!sha256")[^"]+"\s*$') { throw "Packwiz shaderpack is not using managed index SHA-256 semantics: $relative" }
            if ($shaderPaths.Count -ge 32) { throw 'Packwiz shaderpack inventory exceeds the supported limit.' }
            if ($shaderPaths.Contains($relative) -or $managedFiles.ContainsKey($relative)) { throw "Duplicate managed shader path: $relative" }
            $shaderPath = Get-LocalPath $MinecraftDirectory $relative
            if (!(Test-Path -LiteralPath $shaderPath -PathType Leaf)) { throw "Packwiz left required shaderpack missing: $relative" }
            $shaderItem = Get-Item -LiteralPath $shaderPath -Force
            if (($shaderItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Packwiz shaderpack became a reparse point: $relative" }
            $actualShaderHash = Get-Sha256File $shaderPath
            if ($actualShaderHash -cne $expectedHash.ToLowerInvariant()) { throw "Installed shaderpack failed SHA-256 verification: $relative" }
            [void]$shaderPaths.Add($relative)
            $managedFiles[$relative] = $actualShaderHash
            continue
        }

        if ($relative -cmatch '^config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip$') {
            if ($block -match '(?m)^preserve\s*=\s*true\s*$' -or $block -match '(?m)^hash-format\s*=\s*"(?!sha256")[^"]+"\s*$') {
                throw "Packwiz direct Paxi resource pack must use managed index SHA-256 semantics: $relative"
            }
            if ($paxiResourcePackCount -ge 128 -or !$paxiResourcePackPaths.Add($relative) -or $managedFiles.ContainsKey($relative)) {
                throw "Duplicate or excessive Packwiz Paxi resource-pack path: $relative"
            }
            Test-KxManagedRelativePath $relative
            Assert-KxManagedParentDirectories $MinecraftDirectory $relative
            $resourcePackPath = Get-LocalPath $MinecraftDirectory $relative
            if (!(Test-Path -LiteralPath $resourcePackPath -PathType Leaf)) { throw "Packwiz left required Paxi resource pack missing: $relative" }
            $resourcePackItem = Get-Item -LiteralPath $resourcePackPath -Force
            if (($resourcePackItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Packwiz Paxi resource pack became a reparse point: $relative" }
            $actualResourcePackHash = Get-Sha256File $resourcePackPath
            if ($actualResourcePackHash -cne $expectedHash.ToLowerInvariant()) { throw "Installed Paxi resource pack failed index SHA-256 verification: $relative" }
            $managedFiles[$relative] = $actualResourcePackHash
            $paxiResourcePackCount++
            continue
        }

        if ($relative -notmatch '^mods/[^/]+\.jar$' -or $block -notmatch '(?m)^preserve\s*=\s*true\s*$') {
            throw "Non-downloadable mod must be a locally seeded JAR marked preserve=true: $relative"
        }
        if (!$seenModPaths.Add($relative)) { throw "Duplicate managed client mod path: $relative" }
        $expectedMods.Add([IO.Path]::GetFullPath((Get-LocalPath $MinecraftDirectory $relative))) | Out-Null
        $localPath = Get-LocalPath $MinecraftDirectory $relative
        if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { throw "Locally seeded mod is missing; this JAR is not yet downloadable: $relative" }
        $actualHash = Get-Sha256File $localPath
        if ($actualHash -ne $expectedHash.ToLowerInvariant()) { throw "Locally seeded mod failed SHA-256 verification: $relative" }
        $managedFiles[$relative] = $expectedHash.ToLowerInvariant()
    }

    if ($expectedMods.Count -lt 1 -or $expectedMods.Count -gt 512) { throw "Post-update client mod count is invalid: $($expectedMods.Count)." }
    if ($officialMarkerCount -ne 1 -or $shaderPaths.Count -lt 1 -or !$shaderPaths.Contains('shaderpacks/' + $officialShaderName)) { throw 'Packwiz must provide one official-shader marker that names exactly one installed managed shaderpack.' }
    return [pscustomobject]@{ ManagedFiles = $managedFiles; PackTomlSha256 = $packTomlSha256; ModCount = $expectedMods.Count; OfficialShaderName=$officialShaderName; ShaderCount=$shaderPaths.Count; PaxiResourcePackCount=$paxiResourcePackCount }
}

function ConvertFrom-KxGzipBase64([string]$Value, [int]$MaximumBytes) {
    if ([string]::IsNullOrWhiteSpace($Value) -or $Value -match '^__KX_') { throw 'Embedded KxCraft payload was not built into this candidate.' }
    $compressed = [Convert]::FromBase64String($Value)
    $input = [IO.MemoryStream]::new($compressed)
    $gzip = [IO.Compression.GZipStream]::new($input, [IO.Compression.CompressionMode]::Decompress, $false)
    $output = [IO.MemoryStream]::new()
    try {
        $buffer = New-Object byte[] 8192
        while (($read = $gzip.Read($buffer, 0, $buffer.Length)) -gt 0) {
            if (($output.Length + $read) -gt $MaximumBytes) { throw 'Embedded KxCraft payload exceeds its size limit.' }
            $output.Write($buffer, 0, $read)
        }
        return ,$output.ToArray()
    } finally { $output.Dispose(); $gzip.Dispose(); $input.Dispose() }
}

function Write-KxAtomicBytes([string]$Path, [byte[]]$Bytes) {
    $parent = Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    $temporary = $Path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
    try {
        [IO.File]::WriteAllBytes($temporary, $Bytes)
        if (Test-Path -LiteralPath $Path -PathType Leaf) {
            $backup = $temporary + '.bak'
            [IO.File]::Replace($temporary, $Path, $backup, $true)
            [IO.File]::Delete($backup)
        } else { [IO.File]::Move($temporary, $Path) }
    } finally { if (Test-Path -LiteralPath $temporary -PathType Leaf) { [IO.File]::Delete($temporary) } }
}

function Get-KxOfficialShaderFromFiles([string]$MinecraftDirectory, [hashtable]$ManagedFiles) {
    $markerRelative = 'config/kxcraft-official-shader.txt'
    if (!$ManagedFiles.ContainsKey($markerRelative)) { throw 'Packwiz has no managed official-shader marker.' }
    $markerPath = Get-LocalPath $MinecraftDirectory $markerRelative
    if (!(Test-Path -LiteralPath $markerPath -PathType Leaf)) { throw 'The managed official-shader marker is missing.' }
    $markerItem = Get-Item -LiteralPath $markerPath -Force
    if (($markerItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'The official-shader marker is a reparse point.' }
    if ((Get-Sha256File $markerPath) -cne [string]$ManagedFiles[$markerRelative]) { throw 'The official-shader marker failed its Packwiz SHA-256 check.' }
    $name = Get-KxOfficialShaderName (Get-StrictUtf8 ([IO.File]::ReadAllBytes($markerPath)))
    $shaderRelative = 'shaderpacks/' + $name
    if (!$ManagedFiles.ContainsKey($shaderRelative)) { throw 'The official-shader marker points to a shaderpack outside the Packwiz inventory.' }
    $shaderPath = Get-LocalPath $MinecraftDirectory $shaderRelative
    if (!(Test-Path -LiteralPath $shaderPath -PathType Leaf)) { throw "The official shaderpack is missing: $shaderRelative" }
    $shaderItem = Get-Item -LiteralPath $shaderPath -Force
    if (($shaderItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "The official shaderpack is a reparse point: $shaderRelative" }
    if ((Get-Sha256File $shaderPath) -cne [string]$ManagedFiles[$shaderRelative]) { throw "The official shaderpack failed its Packwiz SHA-256 check: $shaderRelative" }
    return $name
}

function Set-KxIrisOfficialShader([string]$MinecraftDirectory, [string]$OfficialShaderName) {
    $name = Get-KxOfficialShaderName ([string]$OfficialShaderName)
    $relative = 'config/iris.properties'
    $path = Get-LocalPath $MinecraftDirectory $relative
    $lines = [Collections.Generic.List[object]]::new()
    $text = ''
    if (Test-Path -LiteralPath $path) {
        if (!(Test-Path -LiteralPath $path -PathType Leaf) -or ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Iris properties are occupied by a non-file or reparse point; preserving them and blocking launch.' }
        $text = Get-KxContentStrictUtf8 ([IO.File]::ReadAllBytes($path))
    }
    $position = 0
    while ($position -lt $text.Length) {
        $newlineAt = $text.IndexOfAny([char[]]@("`r", "`n"), $position)
        if ($newlineAt -lt 0) { $lines.Add([pscustomobject]@{ Core=$text.Substring($position); Eol='' }); $position=$text.Length; break }
        $eol = if ($text[$newlineAt] -eq "`r" -and ($newlineAt + 1) -lt $text.Length -and $text[$newlineAt + 1] -eq "`n") { "`r`n" } else { [string]$text[$newlineAt] }
        $lines.Add([pscustomobject]@{ Core=$text.Substring($position,$newlineAt-$position); Eol=$eol })
        $position = $newlineAt + $eol.Length
    }
    $newline = "`r`n"
    foreach($line in $lines) { if ($line.Eol) { $newline = $line.Eol; break } }
    $desired = [ordered]@{ enableShaders='true'; shaderPack=$name }
    foreach($key in $desired.Keys) {
        $keyIndexes = [Collections.Generic.List[int]]::new()
        for($i=0;$i -lt $lines.Count;$i++) {
            $core = [string]$lines[$i].Core
            if ($core -match '^\s*[#!]') { continue }
            if ($core -match ('^\s*' + [regex]::Escape([string]$key) + '\s*[:=]')) { $keyIndexes.Add($i) }
        }
        if ($keyIndexes.Count -gt 1) { throw "Iris properties contain duplicate '$key' entries; preserving the file and blocking launch." }
        if ($keyIndexes.Count -eq 1) {
            $index = $keyIndexes[0]
            $line = [string]$lines[$index].Core
            $match = [regex]::Match($line,('^(?<prefix>\s*' + [regex]::Escape([string]$key) + '\s*[:=]\s*)(?<value>.*?)(?<spaces>\s*)$'))
            if (!$match.Success) { throw "Iris '$key' property is malformed; preserving the file and blocking launch." }
            $comment = [regex]::Match($line,'(?<comment>\s+#.*)$')
            $suffix = if ($comment.Success) { $comment.Groups['comment'].Value } else { $match.Groups['spaces'].Value }
            if ($match.Groups['value'].Value -cne [string]$desired[$key]) { $lines[$index].Core = $match.Groups['prefix'].Value + [string]$desired[$key] + $suffix }
        } else {
            if ($lines.Count -gt 0 -and !$lines[$lines.Count-1].Eol) { $lines[$lines.Count-1].Eol = $newline }
            $lines.Add([pscustomobject]@{ Core=([string]$key + '=' + [string]$desired[$key]); Eol=$newline })
        }
    }
    $builder = New-Object Text.StringBuilder
    foreach($line in $lines) { [void]$builder.Append($line.Core); [void]$builder.Append($line.Eol) }
    $updated = $builder.ToString()
    if ($updated -cne $text) { Write-KxAtomicBytes $path ((New-Object Text.UTF8Encoding($false)).GetBytes($updated)); return $true }
    return $false
}

function Test-KxFastState([string]$MinecraftDirectory, [string]$PackSha256, [int]$ExpectedModCount, [switch]$VerifyHashes) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $pending = Get-LocalPath $root $script:KxPendingUpdateRelativePath
    if (Test-Path -LiteralPath $pending) { return [pscustomobject]@{ Valid=$false; Reason='unfinished update transaction exists' } }
    $fastPath = Get-LocalPath $root $script:KxFastStateRelativePath
    if (!(Test-Path -LiteralPath $fastPath -PathType Leaf)) { return [pscustomobject]@{ Valid=$false; Reason='no completed fast-state receipt exists' } }
    $fastItem = Get-Item -LiteralPath $fastPath -Force
    if (($fastItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0 -or $fastItem.Length -gt 4194304) { throw 'Fast-state receipt is unsafe; refusing the no-update fast path.' }
    $fastText = Get-Content -LiteralPath $fastPath -Raw -ErrorAction Stop
    Assert-KxJsonNoDuplicateProperties $fastText
    $fast = ConvertFrom-Json -InputObject $fastText -ErrorAction Stop
    if (!(Test-KxJsonHasProperties $fast @('schemaVersion','complete','packTomlSha256','modCount','files')) -or $fast.files -isnot [Array]) {
        return [pscustomobject]@{ Valid=$false; Reason='complete-install receipt is missing required fields' }
    }
    if ($fast.schemaVersion -ne 1 -or $fast.complete -ne $true -or [string]$fast.packTomlSha256 -cne $PackSha256 -or [int]$fast.modCount -ne $ExpectedModCount) {
        return [pscustomobject]@{ Valid=$false; Reason='cached release pin or schema changed' }
    }
    if (!(Test-KxJsonHasProperties $fast @('officialShaderName','shaderCount','paxiResourcePackCount'))) {
        return [pscustomobject]@{ Valid=$false; Reason='complete-install receipt predates Packwiz resource-pack management and requires migration' }
    }
    $receiptPaxiCount = 0
    if (![int]::TryParse([string]$fast.paxiResourcePackCount,[ref]$receiptPaxiCount) -or $receiptPaxiCount -lt 0 -or $receiptPaxiCount -gt 128) {
        return [pscustomobject]@{ Valid=$false; Reason='complete-install receipt has an invalid Paxi resource-pack count' }
    }
    $managed = Get-KxManagedFileState $root $PackTomlUrl
    $entries = @($fast.files)
    $modEntries = @($entries | Where-Object { [string]$_.path -match '^mods/[^/]+\.jar$' })
    $modOwnership = @($managed.Files.Keys | Where-Object { [string]$_ -match '^mods/[^/]+\.jar$' })
    if ($modEntries.Count -ne $ExpectedModCount -or $modOwnership.Count -ne $ExpectedModCount -or $entries.Count -ne $managed.Files.Count -or
        [string]$fast.officialShaderName -cnotmatch '^[^/\\:*?"<>|\x00-\x1f]{1,180}\.zip$' -or [int]$fast.shaderCount -lt 1) {
        return [pscustomobject]@{ Valid=$false; Reason='managed mod/shader inventory differs from the signed release' }
    }
    try {
        if ((Get-KxOfficialShaderFromFiles $root $managed.Files) -cne [string]$fast.officialShaderName) {
            return [pscustomobject]@{ Valid=$false; Reason='official shader marker differs from the complete-install receipt' }
        }
    } catch { return [pscustomobject]@{ Valid=$false; Reason=('official shader assets are incomplete or changed: ' + $_.Exception.Message) } }
    $seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $seenModCount = 0
    $seenShaderCount = 0
    $seenPaxiResourcePackCount = 0
    foreach ($entry in $entries) {
        if (!(Test-KxJsonHasProperties $entry @('path','sha256','length','lastWriteUtcTicks'))) {
            return [pscustomobject]@{ Valid=$false; Reason='fast-state receipt contains an incomplete file record' }
        }
        $relative = [string]$entry.path
        $hash = [string]$entry.sha256
        $length = 0L
        $ticks = 0L
        $isMod = $relative -match '^mods/[^/]+\.jar$'
        $isShader = $relative -match '^shaderpacks/[^/]+\.zip$'
        $isMarker = $relative -ceq 'config/kxcraft-official-shader.txt'
        $isPaxiResourcePack = $relative -cmatch '^config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip$'
        if ((!$isMod -and !$isShader -and !$isMarker -and !$isPaxiResourcePack) -or !$seen.Add($relative) -or $hash -notmatch '^[0-9a-f]{64}$' -or
            ![long]::TryParse([string]$entry.length, [ref]$length) -or $length -lt 1 -or
            ![long]::TryParse([string]$entry.lastWriteUtcTicks, [ref]$ticks) -or $ticks -lt 1 -or
            !$managed.Files.ContainsKey($relative) -or [string]$managed.Files[$relative] -cne $hash) {
            return [pscustomobject]@{ Valid=$false; Reason='fast-state receipt does not match managed ownership records' }
        }
        if ($isMod) { $seenModCount++ }
        if ($isShader) { $seenShaderCount++ }
        if ($isPaxiResourcePack) { $seenPaxiResourcePackCount++ }
        Assert-KxManagedParentDirectories $root $relative
        $path = Get-LocalPath $root $relative
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { return [pscustomobject]@{ Valid=$false; Reason="managed Packwiz file is missing: $relative" } }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A managed Packwiz file is a reparse point: $relative" }
        if ([long]$item.Length -ne $length -or [long]$item.LastWriteTimeUtc.Ticks -ne $ticks) {
            return [pscustomobject]@{ Valid=$false; Reason="managed Packwiz file stat changed: $relative" }
        }
        if (($VerifyHashes -or $isShader -or $isMarker -or $isPaxiResourcePack) -and ((Get-Sha256File $path) -cne $hash)) {
            return [pscustomobject]@{ Valid=$false; Reason="managed Packwiz file hash changed: $relative" }
        }
    }
    if ($seenModCount -ne $ExpectedModCount -or $seenShaderCount -ne [int]$fast.shaderCount -or $seenPaxiResourcePackCount -ne $receiptPaxiCount) {
        return [pscustomobject]@{ Valid=$false; Reason='fast-state mod/shader/Paxi resource-pack counts do not match its inventory' }
    }
    return [pscustomobject]@{ Valid=$true; Reason='signed release pin, managed ownership and files match'; Files=$managed.Files; OfficialShaderName=[string]$fast.officialShaderName; ShaderCount=$seenShaderCount; PaxiResourcePackCount=$seenPaxiResourcePackCount }
}

function Write-KxUpdaterAtomicJson([string]$Path, [object]$Value) {
    $parent = Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    $json = (ConvertTo-Json -InputObject $Value -Depth 100) + "`n"
    Write-KxContentAtomicBytes $Path ([Text.Encoding]::UTF8.GetBytes($json))
}

function Write-KxFastState([string]$MinecraftDirectory, [string]$PackSha256, [int]$ModCount, [hashtable]$ManagedFiles, [string]$OfficialShaderName) {
    $modFileCount = @($ManagedFiles.Keys | Where-Object { [string]$_ -match '^mods/[^/]+\.jar$' }).Count
    $shaderFileCount = @($ManagedFiles.Keys | Where-Object { [string]$_ -match '^shaderpacks/[^/]+\.zip$' }).Count
    $paxiResourcePackCount = @($ManagedFiles.Keys | Where-Object { [string]$_ -cmatch '^config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip$' }).Count
    if ($modFileCount -ne $ModCount -or $shaderFileCount -lt 1 -or $shaderFileCount -gt 32) { throw 'Cannot mark the installation complete: managed mod/shader counts differ from the Packwiz inventory.' }
    if ($paxiResourcePackCount -gt 128) { throw 'Cannot mark the installation complete: Paxi resource-pack count exceeds the supported limit.' }
    $actualOfficial = Get-KxOfficialShaderFromFiles $MinecraftDirectory $ManagedFiles
    if ($actualOfficial -cne (Get-KxOfficialShaderName $OfficialShaderName)) { throw 'Cannot mark the installation complete: the official-shader marker does not match its Packwiz index.' }
    $files = [Collections.Generic.List[object]]::new()
    foreach ($relative in @($ManagedFiles.Keys | Sort-Object)) {
        if ($relative -notmatch '^(?:mods/[^/]+\.jar|shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$') { throw "Unsafe Packwiz path while writing fast-state receipt: $relative" }
        Assert-KxManagedParentDirectories $MinecraftDirectory ([string]$relative)
        $path = Get-LocalPath $MinecraftDirectory $relative
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Cannot mark installation complete; required Packwiz file is missing: $relative" }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Cannot mark a reparse-point Packwiz file as complete: $relative" }
        $hash = Get-Sha256File $path
        if ($hash -cne [string]$ManagedFiles[$relative]) { throw "Cannot mark a changed Packwiz file as complete: $relative" }
        $files.Add([ordered]@{ path=$relative; sha256=$hash; length=[long]$item.Length; lastWriteUtcTicks=[long]$item.LastWriteTimeUtc.Ticks })
    }
    $state = [ordered]@{ schemaVersion=1; complete=$true; packTomlSha256=$PackSha256; modCount=$ModCount; shaderCount=$shaderFileCount; paxiResourcePackCount=$paxiResourcePackCount; officialShaderName=$actualOfficial; files=@($files.ToArray()); verifiedAtUtc=[DateTime]::UtcNow.ToString('o') }
    Write-KxUpdaterAtomicJson (Get-LocalPath $MinecraftDirectory $script:KxFastStateRelativePath) $state
}

function Install-KxOptionsIfMissing([string]$MinecraftDirectory) {
    $path = Get-LocalPath $MinecraftDirectory 'options.txt'
    if (Test-Path -LiteralPath $path) {
        if (!(Test-Path -LiteralPath $path -PathType Leaf) -or ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'options.txt is occupied by a non-file or reparse point; it was preserved.' }
        Write-Output 'KxCraft: options.txt ya existe; se conserva íntegramente.'
        return $false
    }
    $bytes = ConvertFrom-KxGzipBase64 $script:KxOptionsPlaceholder 524288
    if ($bytes.Length -ne 13967 -or (Get-Sha256Bytes $bytes) -cne '68929bc0abb019623af020fa82891c14b248b0fce4d564483c1ab09fa9b4a6e6') { throw 'Embedded default options.txt failed its integrity check.' }
    $temporary = $path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
    $created = $false
    try {
        $stream = [IO.File]::Open($temporary,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
        try { $stream.Write($bytes,0,$bytes.Length) } finally { $stream.Dispose() }
        try { [IO.File]::Move($temporary,$path); $created = $true }
        catch [IO.IOException] {
            if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw }
        }
    } finally {
        if (Test-Path -LiteralPath $temporary -PathType Leaf) { [IO.File]::Delete($temporary) }
    }
    if ($created) {
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0 -or (Get-Sha256File $path) -cne '68929bc0abb019623af020fa82891c14b248b0fce4d564483c1ab09fa9b4a6e6') { throw 'Installed default options.txt failed post-write integrity verification.' }
        Write-Output 'KxCraft: se instaló options.txt porque faltaba; los archivos existentes nunca se reemplazan.'
        return $true
    }
    if (!(Test-Path -LiteralPath $path -PathType Leaf) -or ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'options.txt became an unsafe path during install-if-missing; existing data was preserved.' }
    Write-Output 'KxCraft: options.txt ya existe; se conserva íntegramente.'
    return $false
}

function Initialize-KxBootstrapManifestCache([string]$MinecraftDirectory, [string]$UpdaterDirectory, [byte[]]$ManifestBytes = $null, [byte[]]$SignatureBytes = $null, [string]$TrustedPublicKeyCspBase64 = '') {
    if (($null -eq $ManifestBytes) -xor ($null -eq $SignatureBytes)) { throw 'Both updater manifest bytes and signature bytes must be supplied together.' }
    if ($null -eq $ManifestBytes) {
        $manifestUri = [Uri]$script:KxUpdaterManifestUrl
        $signatureUri = [Uri]($script:KxUpdaterManifestUrl -replace 'manifest\.json$','manifest.sig')
        $ManifestBytes = Get-RemoteBytes -Uri $manifestUri -Phase 'bootstrap-migration.manifest'
        $SignatureBytes = Get-RemoteBytes -Uri $signatureUri -Phase 'bootstrap-migration.signature'
    }
    $trustedKey = if ([string]::IsNullOrWhiteSpace($TrustedPublicKeyCspBase64)) { $script:KxUpdaterTrustedPublicKeyCspBase64 } else { $TrustedPublicKeyCspBase64 }
    if ($manifestBytes.Length -lt 1 -or $manifestBytes.Length -gt 262144 -or $signatureBytes.Length -lt 1 -or $signatureBytes.Length -gt 16384) { throw 'Signed updater manifest exceeded its cache-seed size limit.' }
    if (!(Test-KxContentManifestSignature $ManifestBytes $SignatureBytes $trustedKey)) { throw 'Updater manifest signature is invalid; refusing to cache without a valid online signature.' }

    $manifestText = Get-KxContentStrictUtf8 $ManifestBytes
    Assert-KxJsonNoDuplicateProperties $manifestText
    $release = ConvertFrom-Json -InputObject $manifestText -ErrorAction Stop
    if (!(Test-KxJsonHasProperties $release @('schemaVersion','state','sequence','minimumBootstrapVersion','updaterVersion','bundle','files','channels')) -or
        !(Test-KxJsonHasProperties $release.bundle @('url','length','sha256'))) { throw 'Signed updater manifest is missing required JSON properties.' }
    $sequence = 0
    $bundleLength = 0L
    if ($release.schemaVersion -ne 1 -or [string]$release.state -cne 'PUBLISHED' -or
        ![int]::TryParse([string]$release.sequence,[Globalization.NumberStyles]::None,[Globalization.CultureInfo]::InvariantCulture,[ref]$sequence) -or $sequence -lt 1 -or
        [string]$release.minimumBootstrapVersion -cne '1.0.0' -or [string]$release.updaterVersion -notmatch '^\d+\.\d+\.\d+$' -or
        ![long]::TryParse([string]$release.bundle.length,[ref]$bundleLength) -or $bundleLength -lt 1 -or $bundleLength -gt 4194304 -or
        [string]$release.bundle.sha256 -cnotmatch '^[0-9a-f]{64}$') { throw 'Signed updater manifest has an unsupported schema or invalid release pins.' }
    $bundleUri = $null
    if (![Uri]::TryCreate([string]$release.bundle.url,[UriKind]::Absolute,[ref]$bundleUri) -or $bundleUri.Scheme -cne 'https' -or !$bundleUri.IsDefaultPort -or
        $bundleUri.Host -cne 'raw.githubusercontent.com' -or $bundleUri.AbsolutePath -cnotmatch '^/Francho2002/kxcraft/[0-9a-f]{40}/distribution-v1/updater/releases/\d+\.\d+\.\d+/KxCraft-Updater\.zip$' -or
        ![string]::IsNullOrEmpty($bundleUri.Query) -or ![string]::IsNullOrEmpty($bundleUri.Fragment) -or ![string]::IsNullOrEmpty($bundleUri.UserInfo)) { throw 'Signed updater bundle URL is outside the pinned KxCraft distribution.' }
    $fileEntries = @($release.files)
    if ($fileEntries.Count -ne 2) { throw 'Signed updater manifest does not pin exactly two versioned script files.' }
    $expectedNames = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    [void]$expectedNames.Add('KxCraft-Updater.ps1'); [void]$expectedNames.Add('KxCraft-ManagedFiles.ps1')
    $seenNames = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    foreach ($entry in $fileEntries) {
        if (!(Test-KxJsonHasProperties $entry @('path','sha256','length'))) { throw 'Signed updater file pin is missing required JSON properties.' }
        $name = [string]$entry.path
        $length = 0L
        if (!$expectedNames.Contains($name) -or !$seenNames.Add($name) -or [string]$entry.sha256 -cnotmatch '^[0-9a-f]{64}$' -or
            ![long]::TryParse([string]$entry.length,[ref]$length) -or $length -lt 1 -or $length -gt 1048576) { throw 'Signed updater file pins are malformed or ambiguous.' }
        $localPath = Join-Path $UpdaterDirectory $name
        if (!(Test-Path -LiteralPath $localPath -PathType Leaf) -or (Get-Item -LiteralPath $localPath -Force).Length -ne $length -or (Get-Sha256File $localPath) -cne [string]$entry.sha256) {
            Write-Warning "Bootstrap migration deferred because the currently published signed release does not yet authenticate this private candidate file: $name"
            return $false
        }
    }
    if ($seenNames.Count -ne 2) { throw 'Signed updater manifest omits a required versioned updater file.' }
    $channels = @($release.channels.PSObject.Properties | Where-Object { $_.MemberType -eq 'NoteProperty' })
    if ($channels.Count -ne 1 -or $channels[0].Name -cne 'KxCraft') { throw 'Signed updater manifest does not contain exactly the permanent KxCraft channel.' }
    $channel = $release.channels.KxCraft
    if (!(Test-KxJsonHasProperties $channel @('packTomlUrl','packTomlSha256','packVersion','modCount'))) { throw 'Signed updater KxCraft channel is missing required JSON properties.' }
    $modCount = 0
    if ([string]$channel.packTomlUrl -cne 'https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml' -or
        [string]$channel.packTomlSha256 -cnotmatch '^[0-9a-f]{64}$' -or [string]$channel.packVersion -notmatch '^\d+\.\d+\.\d+$' -or
        ![int]::TryParse([string]$channel.modCount,[ref]$modCount) -or $modCount -lt 1 -or $modCount -gt 512) { throw 'Signed updater manifest KxCraft channel pins are invalid.' }

    $cacheRoot = Join-Path $MinecraftDirectory '.kxcraft\updaters\KxCraft\cache'
    $cursor = [IO.Path]::GetFullPath($MinecraftDirectory)
    foreach ($segment in @('.kxcraft','updaters','KxCraft','cache')) {
        $cursor = Join-Path $cursor $segment
        if (Test-Path -LiteralPath $cursor) {
            $item = Get-Item -LiteralPath $cursor -Force
            if (!$item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Bootstrap manifest cache contains a non-directory or reparse point.' }
        } else { [IO.Directory]::CreateDirectory($cursor) | Out-Null }
    }
    $final = Join-Path $cacheRoot $sequence.ToString([Globalization.CultureInfo]::InvariantCulture)
    if (Test-Path -LiteralPath $final) {
        $item = Get-Item -LiteralPath $final -Force
        if (!$item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Bootstrap manifest cache sequence path is unsafe.' }
        $cachedManifest = [IO.File]::ReadAllBytes((Join-Path $final 'manifest.json'))
        $cachedSignature = [IO.File]::ReadAllBytes((Join-Path $final 'manifest.sig'))
        if ((Get-Sha256Bytes $cachedManifest) -cne (Get-Sha256Bytes $ManifestBytes) -or [Convert]::ToBase64String($cachedSignature) -cne [Convert]::ToBase64String($SignatureBytes)) { throw 'A cached updater sequence already contains different signed bytes.' }
        return $true
    }
    $stage = Join-Path $cacheRoot ('.stage-' + [Guid]::NewGuid().ToString('N'))
    [IO.Directory]::CreateDirectory($stage) | Out-Null
    try {
        [IO.File]::WriteAllBytes((Join-Path $stage 'manifest.json'),$ManifestBytes)
        [IO.File]::WriteAllBytes((Join-Path $stage 'manifest.sig'),$SignatureBytes)
        if (!(Test-KxContentManifestSignature ([IO.File]::ReadAllBytes((Join-Path $stage 'manifest.json'))) ([IO.File]::ReadAllBytes((Join-Path $stage 'manifest.sig'))) $trustedKey)) { throw 'Staged updater manifest cache failed RSA verification.' }
        [IO.Directory]::Move($stage,$final)
    } catch {
        $stageFull = [IO.Path]::GetFullPath($stage)
        $cacheRootFull = [IO.Path]::GetFullPath($cacheRoot).TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
        if ($stageFull.StartsWith($cacheRootFull,[StringComparison]::OrdinalIgnoreCase) -and (Split-Path -Leaf $stageFull) -match '^\.stage-[0-9a-f]{32}$' -and (Test-Path -LiteralPath $stageFull -PathType Container)) { Remove-Item -LiteralPath $stageFull -Recurse -Force }
        throw
    }
    return $true
}

function Install-KxBootstrapMigration([string]$MinecraftDirectory) {
    $bytes = ConvertFrom-KxGzipBase64 $script:KxNewBootstrapPlaceholder 1048576
    $expectedNewHash = $script:KxNewBootstrapSha256
    $newHash = Get-Sha256Bytes $bytes
    if ($expectedNewHash -notmatch '^[0-9a-f]{64}$' -or $newHash -cne $expectedNewHash) { throw 'Embedded migrated Bootstrap failed its integrity check.' }
    $path = Get-LocalPath $MinecraftDirectory 'KxCraft-Bootstrap.ps1'
    if (Test-Path -LiteralPath $path) {
        if (!(Test-Path -LiteralPath $path -PathType Leaf) -or ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { Write-Warning 'Bootstrap migration skipped because its path is not a regular file; the path was preserved.'; return $false }
        $item = Get-Item -LiteralPath $path -Force
        $currentHash = Get-Sha256File $path
        if ($currentHash -ceq $expectedNewHash) { return $false }
        if ($currentHash -cnotin @($script:KxPublishedBootstrapSha256,$script:KxPreviousMigratedBootstrapSha256)) { Write-Warning 'Bootstrap migration skipped because the installed script is locally customized; its bytes were preserved.'; return $false }
        if (!$script:KxBootstrapManifestCacheReady) { Write-Warning 'Bootstrap migration skipped because no authenticated current release manifest was cached; the existing Bootstrap remains intact.'; return $false }
        $temporary = $path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
        $backup = $path + '.pre-updater-1.0.8.' + [Guid]::NewGuid().ToString('N') + '.bak'
        try {
            [IO.File]::WriteAllBytes($temporary,$bytes)
            [IO.File]::Replace($temporary,$path,$backup,$true)
        } finally { if (Test-Path -LiteralPath $temporary -PathType Leaf) { [IO.File]::Delete($temporary) } }
    } else {
        if (!$script:KxBootstrapManifestCacheReady) { Write-Warning 'Bootstrap migration skipped because no authenticated current release manifest was cached; the existing Bootstrap remains intact.'; return $false }
        $temporary = $path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
        try {
            [IO.File]::WriteAllBytes($temporary,$bytes)
            [IO.File]::Move($temporary,$path)
        } catch [IO.IOException] {
            if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw }
            if (((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { Write-Warning 'Bootstrap migration skipped because its path became a reparse point; the path was preserved.' }
            return $false
        } finally { if (Test-Path -LiteralPath $temporary -PathType Leaf) { [IO.File]::Delete($temporary) } }
    }
    if ((Get-Sha256File $path) -cne $expectedNewHash) { throw 'Migrated Bootstrap failed post-write hash verification.' }
    return $true
}

function Assert-KxBootstrapMigrationReady([string]$MinecraftDirectory) {
    $bytes = ConvertFrom-KxGzipBase64 $script:KxNewBootstrapPlaceholder 1048576
    if ($script:KxNewBootstrapSha256 -notmatch '^[0-9a-f]{64}$' -or (Get-Sha256Bytes $bytes) -cne $script:KxNewBootstrapSha256) { throw 'Candidate Bootstrap payload is not pinned correctly.' }
    $path = Get-LocalPath $MinecraftDirectory 'KxCraft-Bootstrap.ps1'
    if (!(Test-Path -LiteralPath $path)) { return }
    if (!(Test-Path -LiteralPath $path -PathType Leaf) -or ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { Write-Warning 'Bootstrap migration skipped because its path is not a regular file; the path was preserved.'; return }
    $currentHash = Get-Sha256File $path
    if ($currentHash -cnotin @($script:KxPublishedBootstrapSha256,$script:KxPreviousMigratedBootstrapSha256,$script:KxNewBootstrapSha256)) { Write-Warning 'Bootstrap migration skipped because the installed script is locally customized; its bytes were preserved.' }
}

function Write-KxUpdaterMetrics([string]$MinecraftDirectory, [string]$Mode) {
    $total = [Math]::Round(([DateTime]::UtcNow - $script:KxPrelaunchStartUtc).TotalMilliseconds,3)
    $networkWait = [Math]::Round(([double]$BootstrapHttpWaitMilliseconds + [double]$script:KxHttpWaitMilliseconds + [double]$script:KxContentHttpWaitMilliseconds),3)
    $metrics = [ordered]@{
        schemaVersion=1; runId=$script:KxPrelaunchRunId; updaterVersion=$script:KxUpdaterVersion; mode=$Mode
        bootstrapHttpRequests=$BootstrapHttpRequests; bootstrapHttpBytes=$BootstrapHttpBytes; updaterHttpRequests=$script:KxHttpRequestCount
        updaterHttpBytes=$script:KxHttpBytesReceived; selectiveContentHttpRequests=$script:KxContentHttpRequestCount
        selectiveContentHttpBytes=$script:KxContentHttpBytesReceived; bootstrapHttpWaitMilliseconds=[Math]::Round([double]$BootstrapHttpWaitMilliseconds,3)
        updaterHttpWaitMilliseconds=[Math]::Round([double]$script:KxHttpWaitMilliseconds,3); selectiveContentHttpWaitMilliseconds=[Math]::Round([double]$script:KxContentHttpWaitMilliseconds,3)
        totalNetworkWaitMilliseconds=$networkWait; localIntegrityVerificationMilliseconds=[Math]::Round([double]$script:KxLocalIntegrityVerificationMilliseconds,3)
        packwizRuns=$script:KxPackwizRunCount
        packwizHttpRequests=if($script:KxPackwizRunCount -eq 0){0}else{$null}; packwizHttpBytes=if($script:KxPackwizRunCount -eq 0){0L}else{$null}; elapsedMilliseconds=$total; recordedAtUtc=[DateTime]::UtcNow.ToString('o')
    }
    $directory = Get-LocalPath $MinecraftDirectory '.kxcraft/prelaunch'
    [IO.Directory]::CreateDirectory($directory) | Out-Null
    Write-KxUpdaterAtomicJson (Join-Path $directory 'updater-run.json') $metrics
    Write-Output ("KxCraft pre-launch metrics: mode={0}; bootstrapHttp={1}; updaterHttp={2}; contentHttp={3}; packwizRuns={4}; networkWaitMs={5}; localIntegrityMs={6}; elapsedMs={7}" -f $Mode,$BootstrapHttpRequests,$script:KxHttpRequestCount,$script:KxContentHttpRequestCount,$script:KxPackwizRunCount,$networkWait,$script:KxLocalIntegrityVerificationMilliseconds,$total)
}

function Assert-KxPrivateTransactionPath([string]$Root, [string]$Path, [string]$ExpectedLeafPattern) {
    $rootFull = [IO.Path]::GetFullPath($Root).TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
    $pathFull = [IO.Path]::GetFullPath($Path)
    if (!$pathFull.StartsWith($rootFull,[StringComparison]::OrdinalIgnoreCase) -or (Split-Path -Leaf $pathFull) -notmatch $ExpectedLeafPattern) {
        throw 'Updater transaction path failed its containment check.'
    }
    return $pathFull
}

function New-KxPackwizTransaction([string]$MinecraftDirectory, [hashtable]$CurrentFiles, [object]$PriorOwnership) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $transactionsRoot = Get-LocalPath $root '.kxcraft/prelaunch/transactions'
    [IO.Directory]::CreateDirectory($transactionsRoot) | Out-Null
    $id = [Guid]::NewGuid().ToString('N')
    $transactionRoot = Join-Path $transactionsRoot $id
    [IO.Directory]::CreateDirectory($transactionRoot) | Out-Null
    if ($null -eq $PriorOwnership) {
        $previous = Get-KxManagedFileState $root $PackTomlUrl
        $packwizPrevious = Get-KxPackwizCachedModState $root
    } else {
        $previous = [pscustomobject]@{ Files = $PriorOwnership.ManagedFiles }
        $packwizPrevious = $PriorOwnership.PackwizFiles
    }
    $oldPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    foreach($relative in @($previous.Files.Keys)) { [void]$oldPaths.Add([string]$relative) }
    foreach($relative in @($packwizPrevious.Keys)) { [void]$oldPaths.Add([string]$relative) }
    foreach($relative in @($CurrentFiles.Keys)) {
        if ([string]$relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$' -or $oldPaths.Contains([string]$relative)) { continue }
        Assert-KxManagedParentDirectories $root ([string]$relative)
        $unownedAsset = Get-LocalPath $root ([string]$relative)
        if (Test-Path -LiteralPath $unownedAsset -PathType Leaf) {
            if ([string]$relative -cmatch '^config/paxi/resourcepacks/' -and (Get-Sha256File $unownedAsset) -cne [string]$CurrentFiles[$relative]) { continue }
            [void]$oldPaths.Add([string]$relative)
        }
    }
    $modBackups = [Collections.Generic.List[object]]::new()
    $missingOldFiles = [Collections.Generic.List[object]]::new()
    $assetBackups = [Collections.Generic.List[object]]::new()
    $assetMissingOldFiles = [Collections.Generic.List[object]]::new()
    foreach($relative in @($oldPaths | Sort-Object)) {
        $relative = [string]$relative
        $isMod = $relative -match '^mods/[^/]+\.jar$'
        $source = Get-LocalPath $root $relative
        $knownHashes = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
        if ($previous.Files.ContainsKey($relative)) { [void]$knownHashes.Add([string]$previous.Files[$relative]) }
        if ($packwizPrevious.ContainsKey($relative)) { [void]$knownHashes.Add([string]$packwizPrevious[$relative]) }
        if ($relative -match '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt)$' -and $CurrentFiles.ContainsKey($relative) -and (Test-Path -LiteralPath $source -PathType Leaf)) {
            [void]$knownHashes.Add((Get-Sha256File $source))
        } elseif ($relative -cmatch '^config/paxi/resourcepacks/' -and $CurrentFiles.ContainsKey($relative) -and (Test-Path -LiteralPath $source -PathType Leaf)) {
            $candidateHash = Get-Sha256File $source
            if ($candidateHash -ceq [string]$CurrentFiles[$relative]) { [void]$knownHashes.Add($candidateHash) }
        }
        if (!(Test-Path -LiteralPath $source)) {
            $newHash = if ($CurrentFiles.ContainsKey($relative)) { [string]$CurrentFiles[$relative] } else { '' }
            if ($isMod) { $missingOldFiles.Add([ordered]@{ path=$relative; currentSha256=$newHash }) }
            else { $assetMissingOldFiles.Add([ordered]@{ path=$relative; currentSha256=$newHash }) }
            continue
        }
        if (!(Test-Path -LiteralPath $source -PathType Leaf)) { throw "Managed Packwiz path is occupied by a non-file before update: $relative" }
        $sourceItem = Get-Item -LiteralPath $source -Force
        if (($sourceItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Cannot back up a reparse-point Packwiz file: $relative" }
        $expectedOldHash = Get-Sha256File $source
        if (!$knownHashes.Contains($expectedOldHash)) { throw "Managed Packwiz file changed before the update transaction began: $relative" }
        $backupRelative = if ($isMod) { 'mods/' + $relative.Substring(5) } else { 'assets/' + $relative }
        $backup = Join-Path $transactionRoot $backupRelative.Replace('/',[IO.Path]::DirectorySeparatorChar)
        [IO.Directory]::CreateDirectory((Split-Path -Parent $backup)) | Out-Null
        [IO.File]::Copy($source,$backup,$false)
        if ((Get-Sha256File $backup) -cne $expectedOldHash) { throw "Could not verify rollback copy for $relative" }
        $backupRecord = [ordered]@{ path=$relative; sha256=$expectedOldHash; length=[long]$sourceItem.Length; lastWriteUtcTicks=[long]$sourceItem.LastWriteTimeUtc.Ticks; backupRelative=$backupRelative }
        if ($isMod) { $modBackups.Add($backupRecord) } else { $assetBackups.Add($backupRecord) }
    }
    $newFiles = [Collections.Generic.List[object]]::new()
    $assetNewFiles = [Collections.Generic.List[object]]::new()
    foreach($relative in @($CurrentFiles.Keys)) {
        if ($oldPaths.Contains([string]$relative)) { continue }
        $target = Get-LocalPath $root ([string]$relative)
        if (Test-Path -LiteralPath $target) { throw "New managed target unexpectedly exists before update: $relative" }
        $newHash = [string]$CurrentFiles[$relative]
        if ($newHash -cnotmatch '^[0-9a-f]{64}$') { throw "New managed target has no valid candidate hash: $relative" }
        if ([string]$relative -match '^mods/[^/]+\.jar$') { $newFiles.Add([ordered]@{ path=[string]$relative; sha256=$newHash }) }
        else { $assetNewFiles.Add([ordered]@{ path=[string]$relative; sha256=$newHash }) }
    }
    $stateBackups = [Collections.Generic.List[object]]::new()
    $stateTargets = @('packwiz.json','.kxcraft-packwiz-state.json',$script:KxFastStateRelativePath,'config/iris.properties')
    $stateDirectory = Join-Path $transactionRoot 'state'
    [IO.Directory]::CreateDirectory($stateDirectory) | Out-Null
    $stateIndex = 0
    foreach($relative in $stateTargets) {
        $target = Get-LocalPath $root $relative
        $exists = Test-Path -LiteralPath $target
        $entry = [ordered]@{ path=$relative; existed=$exists; backupRelative=''; length=0L; sha256=''; lastWriteUtcTicks=0L }
        if ($exists) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf)) { throw "Updater state path is not a regular file: $relative" }
            $item = Get-Item -LiteralPath $target -Force
            if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Updater state path is a reparse point: $relative" }
            $backup = Join-Path $stateDirectory ($stateIndex.ToString('D2') + '.bin')
            [IO.File]::Copy($target,$backup,$false)
            $entry.backupRelative = 'state/' + $stateIndex.ToString('D2') + '.bin'
            $entry.length = [long]$item.Length
            $entry.sha256 = Get-Sha256File $backup
            $entry.lastWriteUtcTicks = [long]$item.LastWriteTimeUtc.Ticks
        }
        $stateBackups.Add($entry)
        $stateIndex++
    }
    $metadata = [ordered]@{ schemaVersion=1; transactionId=$id; modBackups=@($modBackups.ToArray()); missingOldFiles=@($missingOldFiles.ToArray()); newFiles=@($newFiles.ToArray()); assetBackups=@($assetBackups.ToArray()); assetMissingOldFiles=@($assetMissingOldFiles.ToArray()); assetNewFiles=@($assetNewFiles.ToArray()); stateBackups=@($stateBackups.ToArray()) }
    Write-KxUpdaterAtomicJson (Join-Path $transactionRoot 'transaction.json') $metadata
    $pendingPath = Get-LocalPath $root $script:KxPendingUpdateRelativePath
    Write-KxUpdaterAtomicJson $pendingPath ([ordered]@{ schemaVersion=1; transactionId=$id; startedAtUtc=[DateTime]::UtcNow.ToString('o') })
    return [pscustomobject]@{ Id=$id; Root=$transactionRoot; TransactionsRoot=$transactionsRoot }
}

function Remove-KxPackwizTransactionDirectory([string]$TransactionsRoot, [string]$TransactionRoot) {
    $safe = Assert-KxPrivateTransactionPath $TransactionsRoot $TransactionRoot '^[0-9a-f]{32}$'
    if (Test-Path -LiteralPath $safe -PathType Container) { Remove-Item -LiteralPath $safe -Recurse -Force }
}

function Restore-KxFileCopy([string]$Source, [string]$Target) {
    if (Test-Path -LiteralPath $Target) {
        if (!(Test-Path -LiteralPath $Target -PathType Leaf) -or ((Get-Item -LiteralPath $Target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Rollback target is not a regular file: $Target" }
    }
    $parent = Split-Path -Parent $Target
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    $temporary = $Target + '.' + [Guid]::NewGuid().ToString('N') + '.restore'
    $backup = $temporary + '.old'
    [IO.File]::Copy($Source,$temporary,$false)
    if (Test-Path -LiteralPath $Target -PathType Leaf) {
        [IO.File]::Replace($temporary,$Target,$backup,$true)
        if (Test-Path -LiteralPath $backup -PathType Leaf) { [IO.File]::Delete($backup) }
    } else { [IO.File]::Move($temporary,$Target) }
}

function Restore-KxPackwizTransaction([string]$MinecraftDirectory) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $pendingPath = Get-LocalPath $root $script:KxPendingUpdateRelativePath
    if (!(Test-Path -LiteralPath $pendingPath)) { return $false }
    if (!(Test-Path -LiteralPath $pendingPath -PathType Leaf)) { throw 'Interrupted Packwiz transaction marker is not a regular file.' }
    $pendingItem = Get-Item -LiteralPath $pendingPath -Force
    if (($pendingItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Interrupted Packwiz transaction marker is a reparse point.' }
    $pending = Get-Content -LiteralPath $pendingPath -Raw | ConvertFrom-Json -ErrorAction Stop
    if (!(Test-KxJsonHasProperties $pending @('schemaVersion','transactionId')) -or $pending.schemaVersion -ne 1 -or [string]$pending.transactionId -notmatch '^[0-9a-f]{32}$') { throw 'Interrupted Packwiz transaction marker is malformed.' }
    $transactionsRoot = Get-LocalPath $root '.kxcraft/prelaunch/transactions'
    $transactionRoot = Join-Path $transactionsRoot ([string]$pending.transactionId)
    $transactionRoot = Assert-KxPrivateTransactionPath $transactionsRoot $transactionRoot '^[0-9a-f]{32}$'
    $metadataPath = Join-Path $transactionRoot 'transaction.json'
    if (!(Test-Path -LiteralPath $metadataPath -PathType Leaf)) { throw 'Rollback metadata is missing; Minecraft remains blocked until the update is repaired.' }
    $metadata = Get-Content -LiteralPath $metadataPath -Raw | ConvertFrom-Json -ErrorAction Stop
    if (!(Test-KxJsonHasProperties $metadata @('schemaVersion','transactionId','modBackups','missingOldFiles','newFiles','stateBackups')) -or
        $metadata.modBackups -isnot [Array] -or $metadata.missingOldFiles -isnot [Array] -or $metadata.newFiles -isnot [Array] -or $metadata.stateBackups -isnot [Array] -or
        $metadata.schemaVersion -ne 1 -or [string]$metadata.transactionId -cne [string]$pending.transactionId) { throw 'Rollback metadata does not match its transaction marker.' }
    foreach($entry in @($metadata.modBackups)) {
        if (!(Test-KxJsonHasProperties $entry @('path','sha256','backupRelative','lastWriteUtcTicks'))) { throw 'Rollback metadata contains an incomplete mod backup record.' }
        $relative = [string]$entry.path
        if ($relative -notmatch '^mods/[^/]+\.jar$' -or [string]$entry.sha256 -notmatch '^[0-9a-f]{64}$') { throw 'Rollback metadata contains an unsafe mod path or hash.' }
        $backupRelative = [string]$entry.backupRelative
        if ($backupRelative -notmatch '^mods/[^/]+\.jar$') { throw 'Rollback metadata contains an unsafe backup path.' }
        $backup = [IO.Path]::GetFullPath((Join-Path $transactionRoot ($backupRelative.Replace('/',[IO.Path]::DirectorySeparatorChar))))
        $null = Assert-KxPrivateTransactionPath $transactionRoot $backup '\.jar$'
        if (!(Test-Path -LiteralPath $backup -PathType Leaf) -or (Get-Sha256File $backup) -cne [string]$entry.sha256) { throw "Rollback copy is missing or corrupt for $relative" }
        $target = Get-LocalPath $root $relative
        Restore-KxFileCopy $backup $target
        [IO.File]::SetLastWriteTimeUtc($target,[DateTime]::new([long]$entry.lastWriteUtcTicks,[DateTimeKind]::Utc))
        if ((Get-Sha256File $target) -cne [string]$entry.sha256) { throw "Rollback verification failed for $relative" }
    }
    $assetBackups = if ($metadata.PSObject.Properties['assetBackups']) { @($metadata.assetBackups) } else { @() }
    $assetNewFiles = if ($metadata.PSObject.Properties['assetNewFiles']) { @($metadata.assetNewFiles) } else { @() }
    $assetMissingOldFiles = if ($metadata.PSObject.Properties['assetMissingOldFiles']) { @($metadata.assetMissingOldFiles) } else { @() }
    foreach ($optionalArray in @(@{Name='assetBackups';Present=($null -ne $metadata.PSObject.Properties['assetBackups']);Value=$assetBackups},@{Name='assetNewFiles';Present=($null -ne $metadata.PSObject.Properties['assetNewFiles']);Value=$assetNewFiles},@{Name='assetMissingOldFiles';Present=($null -ne $metadata.PSObject.Properties['assetMissingOldFiles']);Value=$assetMissingOldFiles})) {
        if ($optionalArray.Present -and $metadata.PSObject.Properties[[string]$optionalArray.Name].Value -isnot [Array]) { throw "Rollback metadata optional property '$($optionalArray.Name)' is not an array." }
    }
    foreach($entry in $assetBackups) {
        if (!(Test-KxJsonHasProperties $entry @('path','sha256','backupRelative','length','lastWriteUtcTicks'))) { throw 'Rollback metadata contains an incomplete shader asset backup.' }
        $relative = [string]$entry.path
        if ($relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$' -or [string]$entry.sha256 -notmatch '^[0-9a-f]{64}$') { throw 'Rollback metadata contains an unsafe Packwiz asset path or hash.' }
        Assert-KxManagedParentDirectories $root $relative
        $backupRelative = [string]$entry.backupRelative
        if ($backupRelative -cne ('assets/' + $relative)) { throw 'Rollback metadata contains an invalid shader asset backup path.' }
        $backup = [IO.Path]::GetFullPath((Join-Path $transactionRoot ($backupRelative.Replace('/',[IO.Path]::DirectorySeparatorChar))))
        $null = Assert-KxPrivateTransactionPath $transactionRoot $backup '^.+\.(?:zip|txt)$'
        if (!(Test-Path -LiteralPath $backup -PathType Leaf) -or (Get-Item -LiteralPath $backup).Length -ne [long]$entry.length -or (Get-Sha256File $backup) -cne [string]$entry.sha256) { throw "Rollback copy is missing or corrupt for $relative" }
        $target = Get-LocalPath $root $relative
        Restore-KxFileCopy $backup $target
        [IO.File]::SetLastWriteTimeUtc($target,[DateTime]::new([long]$entry.lastWriteUtcTicks,[DateTimeKind]::Utc))
        if ((Get-Sha256File $target) -cne [string]$entry.sha256) { throw "Rollback verification failed for $relative" }
    }
    foreach($entry in @($metadata.newFiles)) {
        if ($entry -is [string]) { throw 'Rollback metadata for a new mod path has no expected hash; preserving it and blocking recovery.' }
        if (!(Test-KxJsonHasProperties $entry @('path','sha256'))) { throw 'Rollback metadata contains an incomplete new mod record.' }
        $relative = [string]$entry.path
        if ([string]$relative -notmatch '^mods/[^/]+\.jar$') { throw 'Rollback metadata contains an unsafe newly created mod path.' }
        if ([string]$entry.sha256 -cnotmatch '^[0-9a-f]{64}$') { throw 'Rollback metadata contains no valid expected hash for a newly created mod path.' }
        $target = Get-LocalPath $root ([string]$relative)
        if (Test-Path -LiteralPath $target) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf)) { throw "A non-file occupies a new mod path; preserving it: $relative" }
            $item = Get-Item -LiteralPath $target -Force
            if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A reparse point occupies a new mod path; preserving it: $relative" }
            if ((Get-Sha256File $target) -cne [string]$entry.sha256) { throw "A changed or personal file occupies a new mod path; preserving it: $relative" }
            Remove-Item -LiteralPath $target -Force
        }
    }
    foreach($entry in $assetNewFiles) {
        if ($entry -is [string]) { throw 'Rollback metadata for a new shader asset path has no expected hash; preserving it and blocking recovery.' }
        if (!(Test-KxJsonHasProperties $entry @('path','sha256'))) { throw 'Rollback metadata contains an incomplete new shader asset record.' }
        $relative = [string]$entry.path
        if ($relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$' -or [string]$entry.sha256 -cnotmatch '^[0-9a-f]{64}$') { throw 'Rollback metadata contains an unsafe newly created Packwiz asset path.' }
        Assert-KxManagedParentDirectories $root $relative
        $target = Get-LocalPath $root $relative
        if (Test-Path -LiteralPath $target) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf) -or ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A personal or unsafe file occupies a new shader asset path; preserving it: $relative" }
            if ((Get-Sha256File $target) -cne [string]$entry.sha256) { throw "A changed or personal file occupies a new shader asset path; preserving it: $relative" }
            Remove-Item -LiteralPath $target -Force
        }
    }
    foreach($entry in @($metadata.missingOldFiles)) {
        if (!(Test-KxJsonHasProperties $entry @('path','currentSha256'))) { throw 'Rollback metadata contains an incomplete previously-missing mod record.' }
        $relative = [string]$entry.path
        if ($relative -notmatch '^mods/[^/]+\.jar$') { throw 'Rollback metadata contains an unsafe previously-missing mod path.' }
        $target = Get-LocalPath $root $relative
        if (Test-Path -LiteralPath $target) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf) -or ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A personal or unsafe file occupies a previously-missing mod path; preserving it: $relative" }
            if ([string]$entry.currentSha256 -notmatch '^[0-9a-f]{64}$' -or (Get-Sha256File $target) -cne [string]$entry.currentSha256) { throw "A changed file occupies a previously-missing mod path; preserving it: $relative" }
            Remove-Item -LiteralPath $target -Force
        }
    }
    foreach($entry in $assetMissingOldFiles) {
        if (!(Test-KxJsonHasProperties $entry @('path','currentSha256'))) { throw 'Rollback metadata contains an incomplete previously-missing shader asset record.' }
        $relative = [string]$entry.path
        if ($relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$') { throw 'Rollback metadata contains an unsafe previously-missing Packwiz asset path.' }
        Assert-KxManagedParentDirectories $root $relative
        $target = Get-LocalPath $root $relative
        if (Test-Path -LiteralPath $target) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf) -or ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A personal or unsafe file occupies a previously-missing shader asset path; preserving it: $relative" }
            if ([string]$entry.currentSha256 -notmatch '^[0-9a-f]{64}$' -or (Get-Sha256File $target) -cne [string]$entry.currentSha256) { throw "A changed file occupies a previously-missing shader asset path; preserving it: $relative" }
            Remove-Item -LiteralPath $target -Force
        }
    }
    foreach($entry in @($metadata.stateBackups)) {
        if (!(Test-KxJsonHasProperties $entry @('path','existed','length','sha256','lastWriteUtcTicks')) -or ($entry.existed -eq $true -and !(Test-KxJsonHasProperties $entry @('backupRelative')))) { throw 'Rollback metadata contains an incomplete state backup record.' }
        $relative = [string]$entry.path
        if ($relative -cnotin @('packwiz.json','.kxcraft-packwiz-state.json',$script:KxFastStateRelativePath,'config/iris.properties')) { throw 'Rollback metadata contains an unapproved state path.' }
        $target = Get-LocalPath $root $relative
        if ([bool]$entry.existed) {
            $backupRelative = [string]$entry.backupRelative
            if ($backupRelative -notmatch '^state/[0-9]{2}\.bin$') { throw 'Rollback metadata contains an unsafe state backup path.' }
            $backup = [IO.Path]::GetFullPath((Join-Path $transactionRoot ($backupRelative.Replace('/',[IO.Path]::DirectorySeparatorChar))))
            $null = Assert-KxPrivateTransactionPath $transactionRoot $backup '^\d{2}\.bin$'
            if (!(Test-Path -LiteralPath $backup -PathType Leaf) -or (Get-Item -LiteralPath $backup).Length -ne [long]$entry.length -or (Get-Sha256File $backup) -cne [string]$entry.sha256) { throw "Rollback state copy is missing or corrupt: $relative" }
            Restore-KxFileCopy $backup $target
            [IO.File]::SetLastWriteTimeUtc($target,[DateTime]::new([long]$entry.lastWriteUtcTicks,[DateTimeKind]::Utc))
        } elseif (Test-Path -LiteralPath $target) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf) -or ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Cannot safely remove newly created updater state: $relative" }
            Remove-Item -LiteralPath $target -Force
        }
    }
    Remove-Item -LiteralPath $pendingPath -Force
    Remove-KxPackwizTransactionDirectory $transactionsRoot $transactionRoot
    return $true
}

function Complete-KxPackwizTransaction([string]$MinecraftDirectory, [object]$Transaction) {
    if ($null -eq $Transaction) { return }
    $pendingPath = Get-LocalPath $MinecraftDirectory $script:KxPendingUpdateRelativePath
    if (Test-Path -LiteralPath $pendingPath -PathType Leaf) { Remove-Item -LiteralPath $pendingPath -Force }
    Remove-KxPackwizTransactionDirectory $Transaction.TransactionsRoot $Transaction.Root
}

$javaEnvironmentValue = $env:INST_JAVA
if ([string]::IsNullOrWhiteSpace($MinecraftDirectory)) { $MinecraftDirectory = $env:INST_MC_DIR }
if ([string]::IsNullOrWhiteSpace($MinecraftDirectory)) { Stop-Launch 'Prism did not provide INST_MC_DIR and the Bootstrap supplied no Minecraft directory.' }
$minecraftDirectory = [IO.Path]::GetFullPath($MinecraftDirectory)
$script:KxRoutineMode = 'online-check'
$transaction = $null
$preflight = $null
$packBytes = $null
try {
    if ($UseAuthenticatedOfflineState) {
        Set-KxUpdaterStage 'reject-legacy-offline-launch-authorization'
        throw 'This Updater requires fresh remote verification. A cached manifest or legacy Bootstrap offline switch cannot authorize Minecraft startup.'
    }

    Set-KxUpdaterStage 'validate-local-launch-inputs'
    if ($ExpectedPackSha256 -notmatch '^[0-9a-f]{64}$' -or $ExpectedModCount -lt 1 -or $ExpectedModCount -gt 512) { throw 'Bootstrap supplied invalid signed Packwiz pins.' }
    $ExpectedPackSha256 = $ExpectedPackSha256.ToLowerInvariant()
    $packUri = $null
    if (![Uri]::TryCreate($PackTomlUrl, [UriKind]::Absolute, [ref]$packUri) -or
        $packUri.Scheme -cne 'https' -or $packUri.Host -cne 'francho2002.github.io' -or
        $packUri.AbsolutePath -cne '/kxcraft/pack/KxCraft/pack.toml' -or !$packUri.IsDefaultPort -or
        ![string]::IsNullOrEmpty($packUri.UserInfo) -or ![string]::IsNullOrEmpty($packUri.Query) -or
        ![string]::IsNullOrEmpty($packUri.Fragment) -or $packUri.AbsoluteUri -cne 'https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml') {
        throw 'Only the permanent KxCraft Packwiz URL is accepted.'
    }
    if (!(Test-Path -LiteralPath $minecraftDirectory -PathType Container)) { throw 'Prism Minecraft directory does not exist.' }

    [void](Install-KxOptionsIfMissing $minecraftDirectory)
    Assert-KxBootstrapMigrationReady $minecraftDirectory

    $bootstrapPath = Get-LocalPath $minecraftDirectory 'KxCraft-Bootstrap.ps1'
    $bootstrapHash = if (Test-Path -LiteralPath $bootstrapPath -PathType Leaf) { Get-Sha256File $bootstrapPath } else { '' }
    if ($bootstrapHash -ceq $script:KxNewBootstrapSha256) {
        $script:KxBootstrapManifestCacheReady = $true
    } elseif ($bootstrapHash -ceq $script:KxPublishedBootstrapSha256 -or [string]::IsNullOrEmpty($bootstrapHash)) {
        Set-KxUpdaterStage 'migration.fetch-current-signed-updater-manifest' $script:KxUpdaterManifestUrl
        $script:KxHttpMaxRetriesPerRequest = 0
        $script:KxBootstrapManifestCacheReady = Initialize-KxBootstrapManifestCache $minecraftDirectory $PSScriptRoot
        if (!$script:KxBootstrapManifestCacheReady) { throw 'The signed current updater manifest could not be verified and cached for Bootstrap migration.' }
        Write-Output 'KxCraft: se verificó en línea y se almacenó el manifiesto firmado para la migración; la caché no autoriza inicios sin conexión.'
    } else {
        # A customized Bootstrap is preserved by Install-KxBootstrapMigration.
        $script:KxBootstrapManifestCacheReady = $true
    }

    Set-KxUpdaterStage 'recover-interrupted-packwiz-transaction'
    $pendingPath = Get-LocalPath $minecraftDirectory $script:KxPendingUpdateRelativePath
    if (Test-Path -LiteralPath $pendingPath) {
        $script:KxRollbackStatus = 'in progress: recovering interrupted Packwiz update'
        if (!(Restore-KxPackwizTransaction $minecraftDirectory)) { throw 'Interrupted Packwiz update could not be recovered.' }
        $script:KxRollbackStatus = 'completed: previous mods, managed shaders, and Iris settings restored'
        Write-Output 'KxCraft: se revirtió una actualización interrumpida y se restauró el último estado completo.'
    }

    Set-KxUpdaterStage 'check-local-fast-state'
    $fast = Test-KxFastState $minecraftDirectory $ExpectedPackSha256 $ExpectedModCount
    if ($fast.Valid) {
        $script:KxRoutineMode = 'fast-online'
        Set-KxUpdaterStage 'verify-signed-selective-content-online' $script:KxContentManifestUrl
        $contentResult = Invoke-KxCraftSelectiveContentUpdate -MinecraftDirectory $minecraftDirectory -ManifestUrl $script:KxContentManifestUrl -TrustedPublicKeyCspBase64 $script:KxContentTrustedPublicKeyCspBase64
        if ($contentResult) { Write-Output $contentResult }
        Set-KxUpdaterStage 'select-official-packwiz-shader'
        Set-KxIrisOfficialShader $minecraftDirectory ([string]$fast.officialShaderName)
        Set-KxUpdaterStage 'install-bootstrap-migration'
        [void](Install-KxBootstrapMigration $minecraftDirectory)
        Set-KxUpdaterStage 'migrate-saved-server-name'
        Write-Output (Invoke-KxCraftServerDatMigration -MinecraftDirectory $minecraftDirectory)
        try { Write-KxUpdaterMetrics $minecraftDirectory $script:KxRoutineMode } catch { Write-Warning ('KxCraft metrics could not be saved: ' + $_.Exception.Message) }
        Write-Output 'KxCraft: se verificaron en línea los manifiestos y la instalación completa; no se ejecutó Packwiz. Minecraft puede iniciarse.'
        exit 0
    }
    $script:KxRoutineMode = 'packwiz-update'
    $script:KxHttpDeadlineUtc = $null
    $script:KxHttpMaxRetriesPerRequest = 2
    $script:KxHttpGlobalRetryBudget = 12
    $script:KxHttpRetryDelayMilliseconds = @(1000,2000)
    if ($null -eq $packBytes) { $packBytes = Get-RemoteBytes -Uri $packUri -Phase 'update.pack-toml' }
    if ((Get-Sha256Bytes $packBytes) -cne $ExpectedPackSha256) { throw 'Downloaded pack.toml does not match the signed updater manifest.' }

    Set-KxUpdaterStage 'preflight-packwiz-shaders-and-mods'
    $preflight = Test-KxCraftManifestDownloadUris $minecraftDirectory $packUri $packBytes
    if ($preflight.PackTomlSha256 -cne $ExpectedPackSha256) { throw 'Packwiz manifest changed during update preflight; refusing to update.' }
    if ($preflight.ModCount -ne $ExpectedModCount) { throw 'Packwiz client mod count does not match the signed updater manifest.' }
    $priorOwnership = Assert-KxManagedModsBeforePackwiz $minecraftDirectory $packUri.AbsoluteUri $preflight.ManagedFiles

    $packwizBootstrap = Join-Path $minecraftDirectory 'packwiz-installer-bootstrap.jar'
    $installer = Join-Path $minecraftDirectory 'packwiz-installer.jar'
    if (!(Test-Path -LiteralPath $packwizBootstrap -PathType Leaf)) { throw 'Official Packwiz bootstrap JAR is missing from the Prism instance.' }
    if ((Get-Sha256File $packwizBootstrap) -ne $script:BootstrapSha256) { throw 'Packwiz bootstrap hash does not match the pinned official v0.0.3 artifact.' }
    if (!(Test-Path -LiteralPath $installer -PathType Leaf)) { throw 'Pinned official Packwiz installer JAR is missing from the Prism instance.' }
    if ((Get-Sha256File $installer) -ne $script:InstallerSha256) { throw 'Packwiz installer hash does not match the pinned official v0.5.14 artifact.' }

    $java = Resolve-KxJavaExecutable $minecraftDirectory $env:INST_JAVA
    Set-KxUpdaterStage 'prepare-packwiz-rollback-transaction'
    $transaction = New-KxPackwizTransaction $minecraftDirectory $preflight.ManagedFiles $priorOwnership
    $bootstrapArguments = @('-jar',$packwizBootstrap,'-g','--bootstrap-no-update','--bootstrap-main-jar',$installer,'-s','client',$packUri.AbsoluteUri)
    $script:KxPackwizRunCount++
    Set-KxUpdaterStage 'run-packwiz-update' $preflight.PackIndexUri.AbsoluteUri
    $null = Invoke-KxProcessAndCheckExitCode -FilePath (Resolve-KxJavaExecutable $minecraftDirectory $env:INST_JAVA) -Arguments $bootstrapArguments -WorkingDirectory $minecraftDirectory -Description 'Java launcher for Packwiz bootstrap'

    $packAfterBytes = Get-RemoteBytes -Uri $packUri -Phase 'post-packwiz.pack-toml'
    if ((Get-Sha256Bytes $packAfterBytes) -cne $ExpectedPackSha256) { throw 'Packwiz release changed or became unavailable during the update; rollback will be attempted.' }
    foreach ($relative in @($preflight.ManagedFiles.Keys)) {
        $localPath = Get-LocalPath $minecraftDirectory $relative
        if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { throw "Packwiz left a required managed file missing: $relative" }
        $localItem = Get-Item -LiteralPath $localPath -Force
        if (($localItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Packwiz target became a reparse point: $relative" }
        if ((Get-Sha256File $localPath) -cne [string]$preflight.ManagedFiles[$relative]) { throw "Installed Packwiz file failed the verified SHA-256 check: $relative" }
    }
    Set-KxUpdaterStage 'record-verified-packwiz-inventory'
    Update-KxManagedFileState $minecraftDirectory $packUri.AbsoluteUri $preflight.ManagedFiles
    Write-KxFastState $minecraftDirectory $ExpectedPackSha256 $ExpectedModCount $preflight.ManagedFiles $preflight.OfficialShaderName

    Set-KxUpdaterStage 'verify-signed-selective-content-online' $script:KxContentManifestUrl
    $contentResult = Invoke-KxCraftSelectiveContentUpdate -MinecraftDirectory $minecraftDirectory -ManifestUrl $script:KxContentManifestUrl -TrustedPublicKeyCspBase64 $script:KxContentTrustedPublicKeyCspBase64
    if ($contentResult) { Write-Output $contentResult }
    Set-KxUpdaterStage 'select-official-packwiz-shader'
    Set-KxIrisOfficialShader $minecraftDirectory ([string]$preflight.OfficialShaderName)
    Set-KxUpdaterStage 'install-bootstrap-migration'
    [void](Install-KxBootstrapMigration $minecraftDirectory)
    Set-KxUpdaterStage 'complete-packwiz-transaction'
    Complete-KxPackwizTransaction $minecraftDirectory $transaction
    $transaction = $null
    Set-KxUpdaterStage 'migrate-saved-server-name'
    Write-Output (Invoke-KxCraftServerDatMigration -MinecraftDirectory $minecraftDirectory)
    $script:KxRollbackStatus = 'not required; update completed and all remote checks passed'
    try { Write-KxUpdaterMetrics $minecraftDirectory $script:KxRoutineMode } catch { Write-Warning ('KxCraft metrics could not be saved: ' + $_.Exception.Message) }
    Write-Output 'KxCraft mod and signed selective-content checks passed. Packwiz updated only the official mod inventory; Minecraft may start.'
} catch {
    $failureMessage = $_.Exception.Message
    if ($script:KxCurrentStage -ceq 'run-packwiz-update' -and $null -ne $preflight) {
        try {
            foreach ($relative in @($preflight.ManagedFiles.Keys)) {
                $localPath = Get-LocalPath $minecraftDirectory ([string]$relative)
                $missingOrChanged = !(Test-Path -LiteralPath $localPath -PathType Leaf)
                if (!$missingOrChanged) { $missingOrChanged = (Get-Sha256File $localPath) -cne [string]$preflight.ManagedFiles[$relative] }
                if ($missingOrChanged) {
                    $targetUrl = if ($preflight.ManagedUrls.ContainsKey([string]$relative)) { [string]$preflight.ManagedUrls[[string]$relative] } else { $preflight.PackIndexUri.AbsoluteUri }
                    Set-KxUpdaterStage 'packwiz-managed-download-or-verification' $targetUrl
                    $failureMessage += " Packwiz did not produce the expected verified file '$relative' from '$targetUrl'."
                    break
                }
            }
        } catch { }
    }
    if ($transaction -or (Test-Path -LiteralPath (Get-LocalPath $minecraftDirectory $script:KxPendingUpdateRelativePath))) {
        $script:KxRollbackStatus = 'in progress'
        try {
            if (Restore-KxPackwizTransaction $minecraftDirectory) {
                $script:KxRollbackStatus = 'completed; previous Packwiz files and Iris settings restored and verified'
                Write-Warning 'KxCraft: falló la actualización y se restauró el último inventario completo.'
            } else {
                $script:KxRollbackStatus = 'not completed; rollback marker remained present'
            }
        } catch {
            $script:KxRollbackStatus = 'failed; transaction marker and backup retained: ' + $_.Exception.Message
            $failureMessage += ' Automatic rollback could not finish: ' + $_.Exception.Message + '. The transaction marker and backup were kept; Minecraft remains blocked.'
        }
    } else {
        $script:KxRollbackStatus = 'not required; no Packwiz transaction had started'
    }
    Stop-Launch $failureMessage
}
