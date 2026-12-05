[CmdletBinding()]
param(
    [string]$ProjectRoot = '',
    [string]$ConfigPath = '',
    [switch]$LibraryOnly
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($ProjectRoot)) {
    $ProjectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
}
else { $ProjectRoot = [IO.Path]::GetFullPath($ProjectRoot) }
if ([string]::IsNullOrWhiteSpace($ConfigPath)) {
    $ConfigPath = Join-Path $ProjectRoot 'data\distribution-update-manager.json'
}
else { $ConfigPath = [IO.Path]::GetFullPath($ConfigPath) }
$script:KxRoot = $ProjectRoot
$script:KxConfigPath = $ConfigPath
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$script:KxChannel = 'KxCraft'
$script:KxPackTomlUrl = 'https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml'
$script:KxPackDirectoryUrl = 'https://francho2002.github.io/kxcraft/pack/KxCraft/'
$script:KxUpdaterManifestUrl = 'https://francho2002.github.io/kxcraft/updater/manifest.json'
$script:KxUpdaterSignatureUrl = 'https://francho2002.github.io/kxcraft/updater/manifest.sig'

function Resolve-KxPath([string]$Path) {
    if ([IO.Path]::IsPathRooted($Path)) { return [IO.Path]::GetFullPath($Path) }
    return [IO.Path]::GetFullPath((Join-Path $script:KxRoot $Path))
}

function Read-KxJson([string]$Path) {
    if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { throw "Falta el archivo requerido: $Path" }
    return (Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json)
}

function Write-KxJsonAtomic([string]$Path, $Value) {
    $parent = Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    $temp = $Path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
    $json = ConvertTo-Json -InputObject $Value -Depth 32
    [IO.File]::WriteAllText($temp, $json + "`n", (New-Object Text.UTF8Encoding($false)))
    $backup = $Path + '.' + [Guid]::NewGuid().ToString('N') + '.bak'
    try {
        if (Test-Path -LiteralPath $Path) {
            [IO.File]::Replace($temp, $Path, $backup)
            if (Test-Path -LiteralPath $backup) { Remove-Item -LiteralPath $backup -Force }
        }
        else { [IO.File]::Move($temp, $Path) }
    }
    catch {
        if ((Test-Path -LiteralPath $backup) -and !(Test-Path -LiteralPath $Path)) { [IO.File]::Move($backup, $Path) }
        if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force }
        throw
    }
}

function Get-KxSha256([string]$Path) {
    return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash.ToLowerInvariant()
}

function Get-KxTomlString([string]$Text, [string]$Name, [switch]$Optional) {
    $pattern = '(?m)^\s*' + [regex]::Escape($Name) + '\s*=\s*"(?<value>(?:[^"\\]|\\.)*)"\s*$'
    $match = [regex]::Match($Text, $pattern)
    if (!$match.Success) {
        if ($Optional) { return $null }
        throw "No se encontró el campo TOML '$Name'."
    }
    $value = $match.Groups['value'].Value
    return $value.Replace('\"', '"').Replace('\\', '\').Replace('\n', [string][char]10).Replace('\r', [string][char]13).Replace('\t', [string][char]9)
}

function ConvertTo-KxTomlString([string]$Value) {
    return '"' + $Value.Replace('\', '\\').Replace('"', '\"').Replace("`r", '\r').Replace("`n", '\n').Replace("`t", '\t') + '"'
}

function Get-KxTomlBlocks([string]$Text) {
    return @([regex]::Split($Text, '(?m)^\[\[files\]\]\s*$') | Select-Object -Skip 1)
}

function Get-KxIndexRecords([string]$IndexText) {
    $records = New-Object System.Collections.Generic.List[object]
    foreach ($block in (Get-KxTomlBlocks $IndexText)) {
        $relative = Get-KxTomlString $block 'file'
        $hash = Get-KxTomlString $block 'hash'
        $meta = ([regex]::Match($block, '(?m)^metafile\s*=\s*true\s*$')).Success
        if ($relative -match '(^|/)\.\.?(/|$)' -or $relative.Contains(':') -or $relative.StartsWith('/')) { throw "Ruta insegura en index.toml: $relative" }
        if ($hash -notmatch '^[0-9a-f]{64}$') { throw "Hash inválido en index.toml: $relative" }
        $records.Add([pscustomobject]@{ path = $relative; hash = $hash; metafile = $meta })
    }
    return @($records.ToArray())
}

function Get-KxJarInfo([string]$Path) {
    $ids = New-Object System.Collections.Generic.List[string]
    $versions = New-Object System.Collections.Generic.List[string]
    $displayNames = New-Object System.Collections.Generic.List[string]
    $zip = [IO.Compression.ZipFile]::OpenRead($Path)
    try {
        foreach ($entryName in @('META-INF/neoforge.mods.toml', 'META-INF/mods.toml')) {
            $entry = $zip.GetEntry($entryName)
            if ($null -eq $entry) { continue }
            $reader = New-Object IO.StreamReader($entry.Open())
            try { $text = $reader.ReadToEnd() } finally { $reader.Dispose() }
            foreach ($match in [regex]::Matches($text, '(?ms)^\[\[mods\]\]\s*(?<body>.*?)(?=^\[\[mods\]\]|\z)')) {
                $body = $match.Groups['body'].Value
                $idMatch = [regex]::Match($body, '(?m)^\s*modId\s*=\s*"(?<v>[^"]+)"')
                if (!$idMatch.Success) { continue }
                $ids.Add($idMatch.Groups['v'].Value)
                $versionMatch = [regex]::Match($body, '(?m)^\s*version\s*=\s*"(?<v>[^"]+)"')
                if ($versionMatch.Success -and $versionMatch.Groups['v'].Value -notmatch '^\$\{') { $versions.Add($versionMatch.Groups['v'].Value) }
                $nameMatch = [regex]::Match($body, '(?m)^\s*displayName\s*=\s*"(?<v>[^"]+)"')
                if ($nameMatch.Success) { $displayNames.Add($nameMatch.Groups['v'].Value) }
            }
            if ($ids.Count -gt 0) { break }
        }
        if ($ids.Count -eq 0) {
            $entry = $zip.GetEntry('fabric.mod.json')
            if ($null -ne $entry) {
                $reader = New-Object IO.StreamReader($entry.Open())
                try { $text = $reader.ReadToEnd() } finally { $reader.Dispose() }
                $idMatch = [regex]::Match($text, '(?m)^\s*"id"\s*:\s*"(?<v>[^"]+)"')
                $versionMatch = [regex]::Match($text, '(?m)^\s*"version"\s*:\s*"(?<v>[^"]+)"')
                if ($idMatch.Success) { $ids.Add($idMatch.Groups['v'].Value) }
                if ($versionMatch.Success) { $versions.Add($versionMatch.Groups['v'].Value) }
            }
        }
    }
    finally { $zip.Dispose() }
    $filenameVersion = [regex]::Match([IO.Path]::GetFileNameWithoutExtension($Path), '(?i)(?:^|[-_+])v?(\d+(?:\.\d+){1,4}(?:[-+][A-Za-z0-9.-]+)?)')
    $version = if ($versions.Count -gt 0) { $versions[0] } elseif ($filenameVersion.Success) { $filenameVersion.Groups[1].Value } else { 'versión no declarada' }
    $name = if ($displayNames.Count -gt 0) { $displayNames[0] } else { [IO.Path]::GetFileNameWithoutExtension($Path) }
    return [pscustomobject]@{ name = $name; filename = [IO.Path]::GetFileName($Path); version = $version; modIds = @($ids.ToArray()) }
}

function Get-KxProfileSnapshot([string]$ModsPath, [string]$ExclusionsPath) {
    if (!(Test-Path -LiteralPath $ModsPath -PathType Container)) { throw "No existe el perfil cliente: $ModsPath" }
    $decisions = Read-KxJson $ExclusionsPath
    $excluded = @{}
    foreach ($decision in $decisions.decisions) {
        if ($decision.installDestination -ceq 'SERVER_ONLY_CONFIRMED_EXCLUDED_FROM_CLIENT') {
            $excluded[[string]$decision.filename] = ([string]$decision.sha256).ToLowerInvariant()
        }
    }
    $sideByHash = @{}
    if ($script:Paths.ContainsKey('sideMetadata') -and (Test-Path -LiteralPath $script:Paths.sideMetadata -PathType Leaf)) {
        $sideData = Read-KxJson $script:Paths.sideMetadata
        foreach ($sideRow in $sideData.files) {
            $sideHash = [string]$sideRow.localSha256
            if ($sideHash -match '^[0-9a-fA-F]{64}$') { $sideByHash[$sideHash.ToLowerInvariant()] = $sideRow }
        }
    }
    $records = New-Object System.Collections.Generic.List[object]
    $excludedRows = New-Object System.Collections.Generic.List[object]
    foreach ($file in (Get-ChildItem -LiteralPath $ModsPath -Filter '*.jar' -File)) {
        $hash = Get-KxSha256 $file.FullName
        if ($excluded.ContainsKey($file.Name)) {
            if ($excluded[$file.Name] -cne $hash) { throw "La exclusión server-only está ligada a otro SHA-256: $($file.Name). Revisar esta decisión antes de distribuir." }
            $excludedRows.Add([pscustomobject]@{ filename = $file.Name; sha256 = $hash; reason = 'SERVER_ONLY_CONFIRMED' })
            continue
        }
        $side = $sideByHash[$hash]
        if ($null -ne $side -and ((Get-KxMapValue $side.modrinth 'clientSide') -ceq 'unsupported' -or (Get-KxMapValue $side.modrinth 'environment') -ceq 'server_only')) {
            $excludedRows.Add([pscustomobject]@{ filename = $file.Name; sha256 = $hash; reason = 'OFFICIAL_SOURCE_METADATA_SERVER_ONLY' })
            continue
        }
        $info = Get-KxJarInfo $file.FullName
        $records.Add([pscustomobject]@{
            filename = $file.Name; path = $file.FullName; bytes = [long]$file.Length; sha256 = $hash
            name = $info.name; version = $info.version; modIds = @($info.modIds); side = 'client'
        })
    }
    return [pscustomobject]@{ records = @($records.ToArray() | Sort-Object filename); excluded = @($excludedRows.ToArray()); profilePath = [IO.Path]::GetFullPath($ModsPath) }
}

function Get-KxPublishedSnapshot([string]$PackRoot, [string]$InventoryPath) {
    $releasePath = Join-Path $PackRoot 'release.json'
    $packPath = Join-Path $PackRoot 'pack.toml'
    $indexPath = Join-Path $PackRoot 'index.toml'
    $release = Read-KxJson $releasePath
    $pack = [IO.File]::ReadAllText($packPath)
    $indexText = [IO.File]::ReadAllText($indexPath)
    if ($release.state -cne 'PUBLISHED') { throw "El baseline no está publicado: $($release.state)" }
    if ([string]$release.packTomlUrl -cne $script:KxPackTomlUrl -or (Get-KxTomlString $pack 'name') -cne 'KxCraft') { throw 'El baseline no usa el nombre y la URL permanentes de KxCraft.' }
    if ((Get-KxSha256 $packPath) -cne [string]$release.packTomlSha256) { throw 'El baseline pack.toml no coincide con release.json.' }
    $indexHash = Get-KxTomlString $pack 'hash'
    if ((Get-KxSha256 $indexPath) -cne $indexHash) { throw 'El baseline index.toml no coincide con pack.toml.' }
    $inventory = Read-KxJson $InventoryPath
    $versionByHash = @{}
    foreach ($row in $inventory.files) {
        if ((Get-KxMapValue $row 'selectedForClientPack') -eq $true -or (Get-KxMapValue $row 'selectedForClient') -eq $true) { $versionByHash[([string]$row.sha256).ToLowerInvariant()] = $row }
    }
    $mods = New-Object System.Collections.Generic.List[object]
    foreach ($entry in (Get-KxIndexRecords $indexText | Where-Object { $_.metafile -and $_.path -match '^mods/[^/]+\.jar\.pw\.toml$' })) {
        $metaPath = Join-Path (Join-Path $PackRoot 'mods') ([IO.Path]::GetFileName($entry.path))
        if (!(Test-Path -LiteralPath $metaPath -PathType Leaf)) { throw "Falta metafile del baseline: $($entry.path)" }
        if ((Get-KxSha256 $metaPath) -cne $entry.hash) { throw "Hash del metafile incorrecto: $($entry.path)" }
        $meta = [IO.File]::ReadAllText($metaPath)
        $filename = Get-KxTomlString $meta 'filename'
        $jarHash = (Get-KxTomlString $meta 'hash').ToLowerInvariant()
        $url = Get-KxTomlString $meta 'url'
        Assert-KxSourceUrl $url
        $known = $versionByHash[$jarHash]
        $name = if ($null -ne $known -and $known.projectName) { [string]$known.projectName } else { Get-KxTomlString $meta 'name' -Optional }
        $version = if ($null -ne $known -and $known.profileModVersion) { [string]$known.profileModVersion } else { Get-KxFilenameVersion $filename }
        $ids = if ($null -ne $known) { @($known.modIds) } else { @() }
        $mods.Add([pscustomobject]@{ filename = $filename; name = $name; version = $version; bytes = if ($null -ne $known) { [long]$known.bytes } else { 0L }; sha256 = $jarHash; modIds = $ids; side = 'client'; url = $url; provider = (Get-KxProvider $url); metafile = $metaPath })
    }
    $fullPackRoot = [IO.Path]::GetFullPath($PackRoot)
    $siteRoot = Split-Path -Parent (Split-Path -Parent $fullPackRoot)
    return [pscustomobject]@{ version = [string]$release.releaseVersion; packRoot = $fullPackRoot; siteRoot = $siteRoot; release = $release; packText = $pack; indexText = $indexText; indexRecords = (Get-KxIndexRecords $indexText); mods = @($mods.ToArray()) }
}

function Get-KxFilenameVersion([string]$Filename) {
    $match = [regex]::Match([IO.Path]::GetFileNameWithoutExtension($Filename), '(?i)(?:^|[-_+])v?(\d+(?:\.\d+){1,4}(?:[-+][A-Za-z0-9.-]+)?)')
    if ($match.Success) { return $match.Groups[1].Value }
    return 'versión anterior no declarada'
}

function Get-KxProvider([string]$Url) {
    $uri = [Uri]$Url
    switch -CaseSensitive ($uri.Host.ToLowerInvariant()) {
        'raw.githubusercontent.com' { return 'GitHub' }
        'cdn.modrinth.com' { return 'Modrinth' }
        { $_ -in @('edge.forgecdn.net', 'mediafilez.forgecdn.net') } { return 'CurseForge' }
        default { throw "Origen no permitido: $($uri.Host)" }
    }
}

function Get-KxMapValue($Map, [string]$Key) {
    if ($null -eq $Map) { return $null }
    if ($Map -is [System.Collections.IDictionary]) {
        if ($Map.Contains($Key)) { return $Map[$Key] }
        return $null
    }
    $property = $Map.PSObject.Properties[$Key]
    if ($null -ne $property) { return $property.Value }
    return $null
}

function Assert-KxSourceUrl([string]$Url) {
    if ($Url -match '(?i)(?:/|%2f)(?:\.|%2e){1,2}(?:/|%2f)') { throw "URL de fuente con segmento de ruta no permitido: $Url" }
    $uri = $null
    if (![Uri]::TryCreate($Url, [UriKind]::Absolute, [ref]$uri)) { throw "URL de fuente inválida: $Url" }
    if ($uri.Scheme -cne 'https' -or !$uri.IsDefaultPort -or $uri.UserInfo -or $uri.Query -or $uri.Fragment) { throw "La fuente debe ser HTTPS sin credenciales, query ni fragment: $Url" }
    $path = [Uri]::UnescapeDataString($uri.AbsolutePath)
    switch ($uri.Host.ToLowerInvariant()) {
        'raw.githubusercontent.com' {
            $segments = @($path.Split('/') | Where-Object { $_ -ne '' })
            if ($path -notmatch '^/Francho2002/kxcraft/[0-9a-f]{40}/binaries/mods/(?:[^/]+/)*[^/]+\.jar$' -or @($segments | Where-Object { $_ -in @('.','..') }).Count -gt 0) { throw "URL raw de KxCraft no inmutable: $Url" }
        }
        'cdn.modrinth.com' { if ($path -notmatch '^/data/[A-Za-z0-9_-]+/versions/[A-Za-z0-9_-]+/[^/]+\.jar$') { throw "URL Modrinth no fijada a versión: $Url" } }
        { $_ -in @('edge.forgecdn.net', 'mediafilez.forgecdn.net') } { if ($path -notmatch '^/files/[0-9]{1,4}/[0-9]{1,4}/[^/]+\.jar$') { throw "URL CurseForge no fijada a archivo: $Url" } }
        default { throw "Host de descarga no autorizado: $($uri.Host)" }
    }
}

function Get-KxNextVersion([string]$Version) {
    if ($Version -notmatch '^(?<major>\d+)\.(?<minor>\d+)\.(?<patch>\d+)$') { throw "Solo se incrementa SemVer estable automáticamente: $Version" }
    return ('{0}.{1}.{2}' -f $Matches.major, $Matches.minor, ([int]$Matches.patch + 1))
}

function Get-KxChangeSet($Baseline, $Current) {
    $oldByName = @{}; foreach ($row in $Baseline.mods) { $oldByName[[string]$row.filename] = $row }
    $newByName = @{}; foreach ($row in $Current.records) { $newByName[[string]$row.filename] = $row }
    $unchanged = New-Object System.Collections.Generic.List[object]
    $updated = New-Object System.Collections.Generic.List[object]
    $added = New-Object System.Collections.Generic.List[object]
    $removed = New-Object System.Collections.Generic.List[object]
    foreach ($old in $Baseline.mods) {
        if ($newByName.ContainsKey([string]$old.filename)) {
            $new = $newByName[[string]$old.filename]
            if ($old.sha256 -ceq $new.sha256) { $unchanged.Add([pscustomobject]@{ old = $old; current = $new }) }
            else { $updated.Add([pscustomobject]@{ old = $old; current = $new; reason = 'SHA-256 cambió' }) }
            $newByName.Remove([string]$old.filename)
        }
        else { $removed.Add($old) }
    }
    foreach ($new in $newByName.Values) { $added.Add($new) }
    # Pair a renamed file as an update only when its mod ID identifies one unique old JAR.
    foreach ($new in @($added.ToArray())) {
        if (@($new.modIds).Count -eq 0) { continue }
        $matches = @($removed.ToArray() | Where-Object { @($_.modIds | Where-Object { $new.modIds -contains $_ }).Count -gt 0 })
        if ($matches.Count -eq 1) {
            $old = $matches[0]
            $updated.Add([pscustomobject]@{ old = $old; current = $new; reason = 'nombre de archivo cambió; modId coincide' })
            [void]$removed.Remove($old); [void]$added.Remove($new)
        }
    }
    return [pscustomobject]@{ added = @($added.ToArray() | Sort-Object filename); updated = @($updated.ToArray() | Sort-Object { $_.current.filename }); removed = @($removed.ToArray() | Sort-Object filename); unchanged = @($unchanged.ToArray() | Sort-Object { $_.current.filename }); excluded = @($Current.excluded) }
}

function Test-KxDownloadedHash([string]$Path, [string]$ExpectedSha256) {
    if (!(Test-Path -LiteralPath $Path -PathType Leaf)) { return $false }
    if ($ExpectedSha256 -notmatch '^[0-9a-f]{64}$') { return $false }
    return ((Get-KxSha256 $Path) -ceq $ExpectedSha256.ToLowerInvariant())
}

function Invoke-KxWebRequestWithRetry([string]$Uri, [string]$OutFile, [int]$TimeoutSec, [hashtable]$Headers, [int]$MaxAttempts = 5, [int]$InitialDelaySeconds = 2) {
    if ($MaxAttempts -lt 1 -or $MaxAttempts -gt 8 -or $InitialDelaySeconds -lt 0 -or $InitialDelaySeconds -gt 10) { throw 'Parámetros de reintento fuera de los límites permitidos.' }
    for ($attempt = 1; $attempt -le $maxAttempts; $attempt++) {
        try {
            return Invoke-WebRequest -Uri $Uri -OutFile $OutFile -UseBasicParsing -TimeoutSec $TimeoutSec -Headers $Headers
        }
        catch {
            $status = 0
            try { $status = [int]$_.Exception.Response.StatusCode } catch {}
            if (!$status) { try { $status = [int]$_.Exception.Response.StatusCode.value__ } catch {} }
            if (!$status) { try { $status = [int]$_.Exception.Data['HttpStatusCode'] } catch {} }
            $transient = $status -in @(408, 429, 500, 502, 503, 504)
            if (!$transient -or $attempt -ge $MaxAttempts) { throw }
            $delay = [Math]::Min(16, [int]($InitialDelaySeconds * [Math]::Pow(2, ($attempt - 1))))
            Write-Host ("HTTP {0} al consultar {1}; reintento {2}/{3} en {4}s." -f $status, $Uri, $attempt, ($MaxAttempts - 1), $delay) -ForegroundColor DarkYellow
            if ($delay -gt 0) { Start-Sleep -Seconds $delay }
        }
    }
    throw "No se pudo obtener $Uri tras $MaxAttempts intentos."
}

function Confirm-KxRemoteSource([string]$Url, [string]$ExpectedSha256, [string]$TempRoot) {
    Assert-KxSourceUrl $Url
    [IO.Directory]::CreateDirectory($TempRoot) | Out-Null
    $temp = Join-Path $TempRoot ([Guid]::NewGuid().ToString('N') + '.download')
    try {
        $null = Invoke-KxWebRequestWithRetry $Url $temp 120 @{ 'User-Agent' = 'KxCraft-Updater-Manager/1.0' }
        if (!(Test-KxDownloadedHash $temp $ExpectedSha256)) { throw "La descarga no coincide con el SHA-256 completo esperado: $Url" }
        return [long](Get-Item -LiteralPath $temp).Length
    }
    finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
}

function Get-KxAuthorizedUpload($Record, [string]$AuthorizationPath) {
    if (!(Test-Path -LiteralPath $AuthorizationPath -PathType Leaf)) { return $false }
    $authorization = Read-KxJson $AuthorizationPath
    foreach ($item in $authorization.files) {
        if ($item.filename -ceq $Record.filename -and ([string]$item.sha256).ToLowerInvariant() -ceq $Record.sha256 -and $item.authorized -eq $true -and $item.publishToRepository -eq $true) { return $item }
    }
    return $false
}

function Get-KxClientSideEvidence($Record, [string]$AuthorizationPath) {
    $hash = ([string]$Record.sha256).ToLowerInvariant()
    if ($script:Paths.ContainsKey('sideMetadata') -and (Test-Path -LiteralPath $script:Paths.sideMetadata -PathType Leaf)) {
        $sideData = Read-KxJson $script:Paths.sideMetadata
        foreach ($row in $sideData.files) {
            if (([string]$row.localSha256).ToLowerInvariant() -cne $hash -or $null -eq $row.modrinth) { continue }
            $clientSide = [string](Get-KxMapValue $row.modrinth 'clientSide')
            $environment = [string](Get-KxMapValue $row.modrinth 'environment')
            if ($clientSide -ceq 'unsupported' -or $environment -ceq 'server_only') {
                return [pscustomobject]@{ verified = $false; serverOnly = $true; evidence = 'La metadata oficial exacta del SHA-256 declara que el archivo no admite cliente.' }
            }
            if ($clientSide -in @('required', 'optional')) {
                return [pscustomobject]@{ verified = $true; serverOnly = $false; evidence = 'Metadata oficial de Modrinth para el SHA-256 exacto declara compatibilidad de cliente.' }
            }
        }
    }
    if ($script:Paths.ContainsKey('inventory') -and (Test-Path -LiteralPath $script:Paths.inventory -PathType Leaf)) {
        $inventory = Read-KxJson $script:Paths.inventory
        foreach ($row in $inventory.files) {
            if (([string]$row.sha256).ToLowerInvariant() -ceq $hash -and (Get-KxMapValue $row 'selectedForClientPack') -eq $true -and (Get-KxMapValue $row 'installDestination') -cne 'SERVER_ONLY_CONFIRMED_EXCLUDED_FROM_CLIENT') {
                return [pscustomobject]@{ verified = $true; serverOnly = $false; evidence = 'Coincide byte por byte con un archivo seleccionado para el perfil cliente en el inventario reconciliado.' }
            }
        }
    }
    if ($script:Paths.ContainsKey('clientSideEvidence') -and (Test-Path -LiteralPath $script:Paths.clientSideEvidence -PathType Leaf)) {
        $evidenceData = Read-KxJson $script:Paths.clientSideEvidence
        foreach ($row in $evidenceData.files) {
            if (([string]$row.filename) -cne [string]$Record.filename -or ([string]$row.sha256).ToLowerInvariant() -cne $hash) { continue }
            $provider = [string](Get-KxMapValue $row 'provider')
            $gameVersion = [string](Get-KxMapValue $row 'minecraft')
            $loader = [string](Get-KxMapValue $row 'loader')
            $evidenceUrl = [string](Get-KxMapValue $row 'evidenceUrl')
            $evidence = [string](Get-KxMapValue $row 'evidence')
            if ((Get-KxMapValue $row 'serverOnlyConfirmed') -eq $true) {
                return [pscustomobject]@{ verified = $false; serverOnly = $true; evidence = ('Hash-bound official side metadata marks this file server-only: ' + $evidence) }
            }
            if ((Get-KxMapValue $row 'clientSideConfirmed') -eq $true -and $gameVersion -ceq '1.21.1' -and $loader -ceq 'NeoForge' -and $provider -in @('Modrinth', 'CurseForge') -and $evidenceUrl -match '^https://(modrinth\.com|www\.curseforge\.com)/' -and ![string]::IsNullOrWhiteSpace($evidence)) {
                return [pscustomobject]@{ verified = $true; serverOnly = $false; evidence = ('Metadata oficial ligada al filename y SHA-256 exactos (' + $provider + '): ' + $evidence) }
            }
        }
    }
    $authorization = Get-KxAuthorizedUpload $Record $AuthorizationPath
    $sideConfirmed = Get-KxMapValue $authorization 'clientSideConfirmed'
    $sideEvidence = [string](Get-KxMapValue $authorization 'clientSideEvidence')
    if ($authorization -and $sideConfirmed -eq $true -and ![string]::IsNullOrWhiteSpace($sideEvidence)) {
        return [pscustomobject]@{ verified = $true; serverOnly = $false; evidence = $sideEvidence }
    }
    return [pscustomobject]@{ verified = $false; serverOnly = $false; evidence = 'No existe evidencia exacta del lado cliente para este SHA-256; confirmar el proyecto/versionado en metadata oficial o agregar una decisión explícita ligada al hash.' }
}

function Find-KxModrinthSource($Record, [string]$TempRoot) {
    $sha = [Security.Cryptography.SHA512]::Create()
    try {
        $stream = [IO.File]::OpenRead($Record.path)
        try { $sha512 = ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() }
        finally { $stream.Dispose() }
    }
    finally { $sha.Dispose() }
    $url = 'https://api.modrinth.com/v2/version_file/' + $sha512 + '?algorithm=sha512'
    try {
        $version = Invoke-RestMethod -Uri $url -Method Get -TimeoutSec 30 -Headers @{ 'User-Agent' = 'KxCraft/1.0 (distribution update manager)' }
        if ($version.game_versions -notcontains '1.21.1') { return $null }
        if ($version.loaders -notcontains 'neoforge') { return $null }
        if ($version.files.Count -lt 1) { return $null }
        $project = Invoke-RestMethod -Uri ('https://api.modrinth.com/v2/project/' + [Uri]::EscapeDataString([string]$version.project_id)) -TimeoutSec 30 -Headers @{ 'User-Agent' = 'KxCraft/1.0 (distribution update manager)' }
        if ($project.client_side -ceq 'unsupported' -or (Get-KxMapValue $version 'environment') -ceq 'server_only') { return [pscustomobject]@{ serverOnly = $true; clientSideVerified = $false; verified = $false; sourceEvidence = 'La metadata oficial de Modrinth marca el proyecto/versionado como no apto para cliente.' } }
        if ($project.client_side -notin @('required', 'optional')) { return [pscustomobject]@{ url = $null; provider = 'Modrinth'; bytes = 0; verified = $true; uploadPending = $false; serverOnly = $false; clientSideVerified = $false; sourceEvidence = 'Hash, versión Minecraft y loader coinciden, pero Modrinth no acredita client_side=required/optional.' } }
        foreach ($file in $version.files) {
            if (!$file.url) { continue }
            $candidateUrl = [string]$file.url
            try { $length = Confirm-KxRemoteSource $candidateUrl $Record.sha256 $TempRoot }
            catch { continue }
            return [pscustomobject]@{ url = $candidateUrl; provider = 'Modrinth'; bytes = $length; verified = $true; uploadPending = $false; serverOnly = $false; clientSideVerified = $true; sourceEvidence = 'Modrinth exact SHA-512 lookup; full downloaded SHA-256 matched; Minecraft 1.21.1, NeoForge, and client-side metadata matched.' }
        }
    }
    catch { return $null }
    return $null
}

function Find-KxCurseForgeSource($Record, [string]$TempRoot) {
    $apiKey = [Environment]::GetEnvironmentVariable('KXCRAFT_CURSEFORGE_API_KEY')
    if ([string]::IsNullOrWhiteSpace($apiKey)) { return $null }
    $name = [IO.Path]::GetFileNameWithoutExtension($Record.filename)
    $filter = [Uri]::EscapeDataString($name)
    $headers = @{ 'x-api-key' = $apiKey; 'User-Agent' = 'KxCraft/1.0 distribution manager' }
    try {
        $search = Invoke-RestMethod -Uri "https://api.curseforge.com/v1/mods/search?gameId=432&searchFilter=$filter&gameVersion=1.21.1&modLoaderType=6&pageSize=25" -Headers $headers -TimeoutSec 30
        $localSha1 = (Get-FileHash -LiteralPath $Record.path -Algorithm SHA1).Hash.ToLowerInvariant()
        foreach ($mod in $search.data) {
            $index = 0
            while ($index -lt 10000) {
                $files = Invoke-RestMethod -Uri "https://api.curseforge.com/v1/mods/$($mod.id)/files?gameVersion=1.21.1&modLoaderType=6&index=$index&pageSize=50" -Headers $headers -TimeoutSec 30
                $page = @($files.data)
                foreach ($file in $page) {
                    if ($file.fileName -cne $Record.filename) { continue }
                    $sha1 = $null
                    foreach ($hash in $file.hashes) { if ([int]$hash.algo -eq 1) { $sha1 = ([string]$hash.value).ToLowerInvariant() } }
                    if ($sha1 -cne $localSha1 -or !$file.downloadUrl) { continue }
                    $candidateUrl = [string]$file.downloadUrl
                    try { $length = Confirm-KxRemoteSource $candidateUrl $Record.sha256 $TempRoot }
                    catch { continue }
                    $side = Get-KxClientSideEvidence $Record $script:Paths.binaryAuthorization
                    return [pscustomobject]@{ url = $candidateUrl; provider = 'CurseForge'; bytes = $length; verified = $true; uploadPending = $false; serverOnly = [bool]$side.serverOnly; clientSideVerified = [bool]$side.verified; sourceEvidence = ('CurseForge files API filtrada a Minecraft 1.21.1/NeoForge (loader 6), SHA-1 exacto del archivo y SHA-256 completo; ' + $side.evidence) }
                }
                if ($page.Count -lt 50) { break }
                $index += $page.Count
            }
        }
    }
    catch { return $null }
    return $null
}

function Get-KxSourceForRecord($Record, $Baseline, $SourceRows, [string]$TempRoot, [string]$AuthorizationPath, [string]$BinaryStage) {
    $same = @($Baseline.mods | Where-Object { $_.sha256 -ceq $Record.sha256 }) | Select-Object -First 1
    if ($null -ne $same) { return [pscustomobject]@{ url = $same.url; provider = $same.provider; bytes = [long]$Record.bytes; verified = $true; uploadPending = $false; serverOnly = $false; clientSideVerified = $true; sourceEvidence = 'Reutilizada desde el snapshot publicado: SHA-256 idéntico y previamente incluido como cliente.' } }
    $side = Get-KxClientSideEvidence $Record $AuthorizationPath
    if ($side.serverOnly) { return [pscustomobject]@{ url = $null; provider = $null; bytes = [long]$Record.bytes; verified = $false; uploadPending = $false; serverOnly = $true; clientSideVerified = $false; sourceEvidence = $side.evidence } }
    $exact = @($SourceRows | Where-Object { ([string]$_.sha256).ToLowerInvariant() -ceq $Record.sha256 -and $_.status -ceq 'DIRECT_SOURCE_VERIFIED' }) | Select-Object -First 1
    if ($null -ne $exact) {
        Assert-KxSourceUrl ([string]$exact.url)
        return [pscustomobject]@{ url = [string]$exact.url; provider = (Get-KxProvider ([string]$exact.url)); bytes = [long]$Record.bytes; verified = $true; uploadPending = $false; serverOnly = $false; clientSideVerified = [bool]$side.verified; sourceEvidence = ('Reutilizada desde fuente previa verificada para el SHA-256 exacto; ' + $side.evidence) }
    }
    $source = Find-KxModrinthSource $Record $TempRoot
    if ($null -eq $source) { $source = Find-KxCurseForgeSource $Record $TempRoot }
    if ($null -ne $source) {
        if ($null -eq $source.PSObject.Properties['clientSideVerified']) { $source | Add-Member -NotePropertyName clientSideVerified -NotePropertyValue ([bool]$side.verified) }
        if ($null -eq $source.PSObject.Properties['serverOnly']) { $source | Add-Member -NotePropertyName serverOnly -NotePropertyValue ([bool]$side.serverOnly) }
        if (!$source.clientSideVerified -and [string]::IsNullOrWhiteSpace([string]$source.sourceEvidence)) { $source.sourceEvidence = $side.evidence }
        return $source
    }
    $uploadAuthorization = Get-KxAuthorizedUpload $Record $AuthorizationPath
    if ($uploadAuthorization) {
        [IO.Directory]::CreateDirectory($BinaryStage) | Out-Null
        $dest = Join-Path $BinaryStage $Record.filename
        Copy-Item -LiteralPath $Record.path -Destination $dest -Force
        if ((Get-KxSha256 $dest) -cne $Record.sha256) { throw "La copia de staging binario no conserva el SHA-256: $($Record.filename)" }
        return [pscustomobject]@{ url = $null; provider = 'GitHub'; bytes = [long]$Record.bytes; verified = $true; uploadPending = $true; serverOnly = $false; clientSideVerified = [bool]$side.verified; stagedPath = $dest; sourceEvidence = ('Autorización exacta local; ' + $side.evidence + ' Pendiente de commit binario inmutable.') }
    }
    return $null
}

function Write-KxMeta([string]$Path, $Record, $Source) {
    if ($Source.uploadPending) { throw "No se puede emitir un metafile Packwiz antes de conocer el SHA del commit binario: $($Record.filename)" }
    Assert-KxSourceUrl ([string]$Source.url)
    $text = 'name = ' + (ConvertTo-KxTomlString ([string]$Record.name)) + "`n" +
        'filename = ' + (ConvertTo-KxTomlString ([string]$Record.filename)) + "`n" +
        'side = "client"' + "`n`n[download]`n" +
        'url = ' + (ConvertTo-KxTomlString ([string]$Source.url)) + "`n" +
        'hash-format = "sha256"' + "`n" +
        'hash = ' + (ConvertTo-KxTomlString ([string]$Record.sha256)) + "`n"
    [IO.Directory]::CreateDirectory((Split-Path -Parent $Path)) | Out-Null
    [IO.File]::WriteAllText($Path, $text, (New-Object Text.UTF8Encoding($false)))
}

function Update-KxIndexAndPack($PackRoot, $Baseline, $Records, $Sources, [string]$Version) {
    $oldStatic = @($Baseline.indexRecords | Where-Object { $_.path -notmatch '^mods/[^/]+\.jar\.pw\.toml$' })
    $indexLines = New-Object System.Collections.Generic.List[string]
    $indexLines.Add('hash-format = "sha256"'); $indexLines.Add('')
    foreach ($record in @($Records | Sort-Object filename)) {
        $metaPath = Join-Path (Join-Path $PackRoot 'mods') ($record.filename + '.pw.toml')
        $hash = Get-KxSha256 $metaPath
        $relative = 'mods/' + $record.filename + '.pw.toml'
        $indexLines.Add('[[files]]'); $indexLines.Add('file = ' + (ConvertTo-KxTomlString $relative)); $indexLines.Add('hash = ' + (ConvertTo-KxTomlString $hash)); $indexLines.Add('metafile = true'); $indexLines.Add('')
    }
    foreach ($entry in $oldStatic) {
        $relativePath = Join-Path $PackRoot ($entry.path.Replace('/', [IO.Path]::DirectorySeparatorChar))
        if (!(Test-Path -LiteralPath $relativePath -PathType Leaf)) { throw "Falta payload estático preexistente en el snapshot: $($entry.path)" }
        $actualHash = Get-KxSha256 $relativePath
        if ($actualHash -cne $entry.hash) { throw "Cambió un archivo estático fuera del alcance: $($entry.path)" }
        $indexLines.Add('[[files]]'); $indexLines.Add('file = ' + (ConvertTo-KxTomlString $entry.path)); $indexLines.Add('hash = ' + (ConvertTo-KxTomlString $entry.hash)); if ($entry.metafile) { $indexLines.Add('metafile = true') } else { $indexLines.Add('metafile = false') }; $indexLines.Add('')
    }
    $indexPath = Join-Path $PackRoot 'index.toml'
    [IO.File]::WriteAllText($indexPath, ($indexLines -join "`n").TrimEnd() + "`n", (New-Object Text.UTF8Encoding($false)))
    $packPath = Join-Path $PackRoot 'pack.toml'
    $packText = [IO.File]::ReadAllText($packPath)
    $packText = [regex]::Replace($packText, '(?m)^version\s*=\s*"[^"]*"\s*$', ('version = ' + (ConvertTo-KxTomlString $Version)))
    $packText = [regex]::Replace($packText, '(?m)^hash\s*=\s*"[0-9a-f]+"\s*$', ('hash = ' + (ConvertTo-KxTomlString (Get-KxSha256 $indexPath))))
    [IO.File]::WriteAllText($packPath, $packText, (New-Object Text.UTF8Encoding($false)))
}

function Update-KxRelease($PackRoot, $Baseline, $Records, $Sources, [string]$Version, [string]$State, [string]$SourceMapPath, [string]$RawCommit) {
    $packPath = Join-Path $PackRoot 'pack.toml'; $indexPath = Join-Path $PackRoot 'index.toml'
    $providers = @{ GitHub = 0; Modrinth = 0; CurseForge = 0 }
    $files = New-Object System.Collections.Generic.List[object]
    foreach ($record in @($Records | Sort-Object filename)) {
        $source = Get-KxMapValue $Sources ([string]$record.filename)
        if ($null -eq $source -or $source.uploadPending -or !$source.url) { throw "Fuente no completada para $($record.filename)." }
        $provider = [string]$source.provider
        if (!$providers.ContainsKey($provider)) { throw "Proveedor desconocido para $($record.filename): $provider" }
        $providers[$provider]++
        $files.Add([pscustomobject]@{ filename = $record.filename; bytes = [long]$record.bytes; sha256 = $record.sha256; status = 'DIRECT_SOURCE_VERIFIED'; provider = $provider; url = $source.url; sourceEvidence = $source.sourceEvidence })
    }
    $sourceMap = [pscustomobject]@{ schemaVersion = 1; releaseVersion = $Version; generatedAtUtc = [DateTime]::UtcNow.ToString('o'); files = @($files.ToArray()) }
    Write-KxJsonAtomic $SourceMapPath $sourceMap
    $entryCount = (Get-KxIndexRecords ([IO.File]::ReadAllText($indexPath))).Count
    $release = [ordered]@{
        schemaVersion = 1; state = $State; releaseVersion = $Version
        packTomlUrl = $script:KxPackTomlUrl
        packTomlSha256 = Get-KxSha256 $packPath; modCount = $Records.Count; indexEntryCount = $entryCount
        downloadableGitHubModCount = $providers.GitHub; downloadableModrinthModCount = $providers.Modrinth
        downloadableCurseForgeModCount = $providers.CurseForge; zipSeededPreservedModCount = 0
        rawBinaryCommit = $RawCommit; exactSourceBlockerCount = 0; sourceMapSha256 = Get-KxSha256 $SourceMapPath
    }
    Write-KxJsonAtomic (Join-Path $PackRoot 'release.json') ([pscustomobject]$release)
    return [pscustomobject]@{ release = [pscustomobject]$release; sourceMap = $sourceMap }
}

function Assert-KxSnapshot($Snapshot) {
    $packRoot = [string]$Snapshot.packRoot
    $pack = [IO.File]::ReadAllText((Join-Path $packRoot 'pack.toml'))
    $indexPath = Join-Path $packRoot 'index.toml'
    $release = Read-KxJson (Join-Path $packRoot 'release.json')
    if ((Get-KxTomlString $pack 'version') -cne [string]$release.releaseVersion) { throw 'La versión Packwiz y release.json no coinciden.' }
    if ((Get-KxTomlString $pack 'name') -cne 'KxCraft' -or [string]$release.packTomlUrl -cne $script:KxPackTomlUrl) { throw 'El snapshot debe usar exclusivamente el nombre KxCraft y la URL permanente.' }
    if ((Get-KxTomlString $pack 'minecraft') -cne '1.21.1' -or (Get-KxTomlString $pack 'neoforge') -cne '21.1.265') { throw 'Minecraft/NeoForge del paquete cambiaron sin autorización.' }
    if ((Get-KxSha256 $indexPath) -cne (Get-KxTomlString $pack 'hash')) { throw 'El hash del índice no coincide con pack.toml.' }
    if ((Get-KxSha256 (Join-Path $packRoot 'pack.toml')) -cne [string]$release.packTomlSha256) { throw 'El hash de pack.toml no coincide con release.json.' }
    $entries = Get-KxIndexRecords ([IO.File]::ReadAllText($indexPath))
    $mods = @($entries | Where-Object { $_.metafile -and $_.path -match '^mods/[^/]+\.jar\.pw\.toml$' })
    if ($mods.Count -ne [int]$release.modCount) { throw "Recuento de mods indexados ($($mods.Count)) no coincide con release.json ($($release.modCount))." }
    foreach ($entry in $entries) {
        $path = [IO.Path]::GetFullPath((Join-Path $packRoot ($entry.path.Replace('/', [IO.Path]::DirectorySeparatorChar))))
        $prefix = [IO.Path]::GetFullPath($packRoot).TrimEnd('\') + '\'
        if (!$path.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase) -or !(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Archivo indexado ausente o inseguro: $($entry.path)" }
        if ((Get-KxSha256 $path) -cne $entry.hash) { throw "Hash de entrada Packwiz incorrecto: $($entry.path)" }
        if ($entry.metafile -and $entry.path -match '^mods/') {
            $meta = [IO.File]::ReadAllText($path)
            if ((Get-KxTomlString $meta 'side') -cne 'client') { throw "Metafile no marcado client: $($entry.path)" }
            if ($meta -match '(?im)^\[update\]\s*$') { throw "No se admite update block de marketplace: $($entry.path)" }
            $url = Get-KxTomlString $meta 'url'; Assert-KxSourceUrl $url
        }
    }
    if ($release.state -cne 'PUBLISHED' -and $release.state -cne 'CANDIDATE') { throw "Estado de release inválido: $($release.state)" }
    if ($release.rawBinaryCommit -notmatch '^[0-9a-f]{40}$') { throw 'Commit binario inválido.' }
    return [pscustomobject]@{ release = $release; entries = $entries; mods = $mods }
}

function Write-KxManagerConfigDefaults {
    if (!(Test-Path -LiteralPath $script:KxConfigPath -PathType Leaf)) { throw "No existe config de distribución: $script:KxConfigPath" }
    $script:KxConfig = Read-KxJson $script:KxConfigPath
    if ([string]$script:KxConfig.github.repositoryPackPrefix -cne 'site/pack/KxCraft' -or
        [string]$script:KxConfig.urls.pack -cne $script:KxPackTomlUrl -or
        [string]$script:KxConfig.urls.release -cne ($script:KxPackDirectoryUrl + 'release.json') -or
        [string]$script:KxConfig.urls.packDirectory -cne $script:KxPackDirectoryUrl) {
        throw 'La configuración intenta cambiar el canal o la URL oficial permanente de KxCraft.'
    }
    $script:Paths = @{}
    foreach ($name in @('clientMods', 'exclusions', 'inventory', 'sideMetadata', 'sourceMap', 'seedPackRoot', 'seedSiteRoot', 'statePath', 'candidateRoot', 'binaryAuthorization')) {
        $script:Paths[$name] = Resolve-KxPath ([string]$script:KxConfig.paths.$name)
    }
    if ($null -ne $script:KxConfig.paths.PSObject.Properties['clientSideEvidence'] -and ![string]::IsNullOrWhiteSpace([string]$script:KxConfig.paths.clientSideEvidence)) {
        $script:Paths.clientSideEvidence = Resolve-KxPath ([string]$script:KxConfig.paths.clientSideEvidence)
    }
    return $script:KxConfig
}

function Get-KxSourceRows {
    $data = Read-KxJson $script:Paths.sourceMap
    return @($data.files)
}

function Get-KxBaseline {
    $statePath = $script:Paths.statePath
    if (Test-Path -LiteralPath $statePath -PathType Leaf) {
        $state = Read-KxJson $statePath
        $packRoot = Resolve-KxPath ([string]$state.publishedPackRoot)
        $inventoryPath = Resolve-KxPath ([string]$state.inventoryPath)
    }
    else {
        $packRoot = $script:Paths.seedPackRoot
        $inventoryPath = $script:Paths.inventory
    }
    $snapshot = Get-KxPublishedSnapshot $packRoot $inventoryPath
    if (!(Test-KxRemoteBaseline $snapshot)) { throw 'El canal publicado no coincide con el baseline local de última versión. No se preparó nada; primero sincronizar el baseline de forma controlada.' }
    $snapshot | Add-Member -NotePropertyName package -NotePropertyValue (Get-KxBaselinePackagePin $snapshot) -Force
    return $snapshot
}

function Get-KxBaselinePackagePin($Snapshot) {
    $headers = @{ 'Cache-Control'='no-cache, no-store'; Pragma='no-cache'; 'User-Agent'='KxCraft-Updater-Manager/1.0' }
    $htmlPath = Join-Path ([IO.Path]::GetTempPath()) ('kx-baseline-page-' + [Guid]::NewGuid().ToString('N') + '.html')
    try {
        $null = Invoke-KxWebRequestWithRetry 'https://francho2002.github.io/kxcraft/index.html' $htmlPath 45 $headers
        $html = [IO.File]::ReadAllText($htmlPath)
    }
    finally { if (Test-Path -LiteralPath $htmlPath) { Remove-Item -LiteralPath $htmlPath -Force } }
    $panelPattern = '(?is)<article\b(?=[^>]*\bkx-play-panel--pack\b)[^>]*>.*?</article>'
    $panels = [regex]::Matches($html,$panelPattern)
    if ($panels.Count -ne 1) { throw 'La página pública no contiene una única tarjeta de descarga de KxCraft; no se puede preparar un rollback seguro.' }
    $panel = $panels[0].Value
    $packageUrlPattern = 'https://github\.com/Francho2002/kxcraft/releases/(?:latest/download|download/kxc-[A-Za-z0-9.-]+)/KxCraft\.zip'
    $links = [regex]::Matches($panel,'(?i)href="(?<url>' + $packageUrlPattern + ')"')
    $importSpanPattern = '(?is)<span\b(?=[^>]*\bid="kxcraft-import-url")[^>]*>(?<url>' + $packageUrlPattern + ')</span>'
    $importSpans = [regex]::Matches($panel,$importSpanPattern)
    $hashes = [regex]::Matches($panel,'(?i)SHA-256\s*<code\b[^>]*>(?<sha>[0-9a-f]{64})</code>')
    if (($links.Count + $importSpans.Count) -ne 1 -or $hashes.Count -ne 1) { throw 'La tarjeta pública de KxCraft no fija un único ZIP y SHA-256 para el baseline; no se puede preparar un rollback seguro.' }
    $expectedHash = $hashes[0].Groups['sha'].Value.ToLowerInvariant()
    $localZip = Join-Path $script:KxRoot 'distribution-v1\packages\KxCraft.zip'
    if (!(Test-Path -LiteralPath $localZip -PathType Leaf)) { throw 'Falta el KxCraft.zip oficial local requerido para fijar el baseline.' }
    $localLength = [long](Get-Item -LiteralPath $localZip).Length
    if ((Get-KxSha256 $localZip) -cne $expectedHash) { throw 'El ZIP oficial local no coincide con el SHA-256 de la página pública; se bloquea el rollback.' }
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $latest = Invoke-KxGhApi 'GET' ("repos/{0}/releases/latest" -f $repo)
    $assets = @($latest.assets | Where-Object { [string]$_.name -ceq 'KxCraft.zip' })
    if ([bool]$latest.prerelease -or $assets.Count -ne 1 -or [long]$assets[0].size -ne $localLength) { throw 'La release latest no contiene el único KxCraft.zip estable del tamaño del baseline local.' }
    $tag = [string]$latest.tag_name
    $allowedBaselineTags = @("kxc-$($Snapshot.version)", "kxc-$($Snapshot.version)-final")
    if ($tag -cnotin $allowedBaselineTags) { throw ("La release latest $tag no corresponde a la versión Packwiz del baseline $($Snapshot.version).") }
    $assetUrl = [string]$assets[0].browser_download_url
    if ($assetUrl -cne ('https://github.com/Francho2002/kxcraft/releases/download/' + $tag + '/KxCraft.zip')) { throw 'El asset latest no usa la URL versionada esperada.' }
    $pageUrl = if ($links.Count -eq 1) { $links[0].Groups['url'].Value } else { $importSpans[0].Groups['url'].Value }
    if ($pageUrl -cne 'https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip' -and $pageUrl -cne $assetUrl) { throw 'El enlace público del baseline no corresponde al asset inmutable de la release latest.' }
    return [pscustomobject]@{ fileName='KxCraft.zip'; length=$localLength; sha256=$expectedHash; url=$assetUrl; tag=$tag; releaseId=[long]$latest.id; assetId=[long]$assets[0].id; path=$localZip; prerelease=$false }
}

function Get-KxVerifiedRemoteUpdaterManifest {
    $manifestPath = Join-Path ([IO.Path]::GetTempPath()) ('kx-updater-manifest-' + [Guid]::NewGuid().ToString('N') + '.json')
    $signaturePath = Join-Path ([IO.Path]::GetTempPath()) ('kx-updater-signature-' + [Guid]::NewGuid().ToString('N') + '.txt')
    $publicKeyPath = Join-Path $script:KxRoot 'tools\distribution\updater\public-key.csp.base64'
    $headers = @{ 'Cache-Control' = 'no-cache, no-store'; Pragma = 'no-cache'; 'User-Agent' = 'KxCraft-Updater-Manager/1.0' }
    try {
        Invoke-WebRequest -Uri ($script:KxUpdaterManifestUrl + '?kx-verify=' + [Guid]::NewGuid().ToString('N')) -OutFile $manifestPath -UseBasicParsing -TimeoutSec 30 -Headers $headers
        Invoke-WebRequest -Uri ($script:KxUpdaterSignatureUrl + '?kx-verify=' + [Guid]::NewGuid().ToString('N')) -OutFile $signaturePath -UseBasicParsing -TimeoutSec 30 -Headers $headers
        $manifestBytes = [IO.File]::ReadAllBytes($manifestPath)
        if ($manifestBytes.Length -lt 2 -or $manifestBytes.Length -gt 65536) { throw 'El manifiesto remoto excede los límites de tamaño esperados.' }
        if (!(Test-Path -LiteralPath $publicKeyPath -PathType Leaf)) { throw 'Falta la clave pública RSA fijada para validar el manifiesto remoto.' }
        $manifestText = [Text.UTF8Encoding]::new($false,$true).GetString($manifestBytes)
        $remote = $manifestText | ConvertFrom-Json -ErrorAction Stop
        $signatureBytes = [Convert]::FromBase64String(([IO.File]::ReadAllText($signaturePath)).Trim())
        $keyBytes = [Convert]::FromBase64String(([IO.File]::ReadAllText($publicKeyPath)).Trim())
        $rsa = New-Object Security.Cryptography.RSACryptoServiceProvider
        try {
            $rsa.PersistKeyInCsp = $false
            $rsa.ImportCspBlob($keyBytes)
            if (!$rsa.VerifyData($manifestBytes,'SHA256',$signatureBytes)) { throw 'La firma RSA del manifiesto remoto es inválida.' }
        }
        finally { $rsa.Dispose() }
        $sequence = 0
        if ([int]$remote.schemaVersion -ne 1 -or [string]$remote.state -cne 'PUBLISHED' -or ![int]::TryParse([string]$remote.sequence,[ref]$sequence) -or $sequence -lt 1) { throw 'El manifiesto remoto no es una publicación válida con secuencia positiva.' }
        $updaterVersion = [string]$remote.updaterVersion
        if ($updaterVersion -notmatch '^\d+\.\d+\.\d+$' -or [long]$remote.bundle.length -le 0 -or [string]$remote.bundle.sha256 -notmatch '^[0-9a-f]{64}$' -or [string]$remote.bundle.url -notmatch ('^https://raw\.githubusercontent\.com/Francho2002/kxcraft/[0-9a-f]{40}/distribution-v1/updater/releases/' + [regex]::Escape($updaterVersion) + '/KxCraft-Updater\.zip$')) { throw 'El pin inmutable del Updater remoto es inválido.' }
        $channels = @($remote.channels.PSObject.Properties | Where-Object { $_.MemberType -eq 'NoteProperty' })
        if ($channels.Count -ne 1) { throw 'El manifiesto remoto no contiene exactamente un canal firmado.' }
        $channel = $channels[0].Value
        if ([string]$channel.packVersion -notmatch '^\d+\.\d+\.\d+$' -or [string]$channel.packTomlSha256 -notmatch '^[0-9a-f]{64}$' -or [int]$channel.modCount -lt 1) { throw 'El pin de Packwiz del manifiesto remoto es inválido.' }
        $packUri = $null
        if (![Uri]::TryCreate([string]$channel.packTomlUrl,[UriKind]::Absolute,[ref]$packUri) -or $packUri.Scheme -cne 'https' -or $packUri.Host -cne 'francho2002.github.io' -or $packUri.AbsolutePath -notmatch '^/kxcraft/pack/[a-z0-9-]+/pack\.toml$') { throw 'El manifiesto remoto no apunta a un canal de Packwiz de KxCraft válido.' }
        return [pscustomobject]@{ manifest = $remote; sequence = $sequence; channelName = [string]$channels[0].Name; channel = $channel; sha256 = Get-KxSha256 $manifestPath }
    }
    catch { throw "No se pudo verificar el manifiesto firmado actualmente publicado. $($_.Exception.Message)" }
    finally {
        foreach ($path in @($manifestPath,$signaturePath)) { if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue } }
    }
}

function Get-KxRemoteTextSnapshot([string]$Uri, [int]$MaximumBytes = 1048576) {
    $tempPath = Join-Path ([IO.Path]::GetTempPath()) ('kx-remote-text-' + [Guid]::NewGuid().ToString('N') + '.tmp')
    $headers = @{ 'Cache-Control' = 'no-cache, no-store'; Pragma = 'no-cache'; 'User-Agent' = 'KxCraft-Updater-Manager/1.0' }
    try {
        Invoke-WebRequest -Uri ($Uri + $(if ($Uri.Contains('?')) { '&' } else { '?' }) + 'kx-verify=' + [Guid]::NewGuid().ToString('N')) -OutFile $tempPath -UseBasicParsing -TimeoutSec 30 -Headers $headers
        $item = Get-Item -LiteralPath $tempPath
        if ($item.Length -lt 1 -or $item.Length -gt $MaximumBytes) { throw "La respuesta remota excede el límite de $MaximumBytes bytes." }
        $bytes = [IO.File]::ReadAllBytes($tempPath)
        return [pscustomobject]@{ text = [Text.UTF8Encoding]::new($false,$true).GetString($bytes); sha256 = Get-KxSha256 $tempPath; length = [long]$bytes.Length }
    }
    finally { if (Test-Path -LiteralPath $tempPath) { Remove-Item -LiteralPath $tempPath -Force -ErrorAction SilentlyContinue } }
}

function Get-KxChannelMigrationDecision($RemoteManifest, $Baseline) {
    $manifest = if ($RemoteManifest -is [System.Management.Automation.PSCustomObject] -and $null -ne $RemoteManifest.PSObject.Properties['manifest']) { $RemoteManifest.manifest } else { $RemoteManifest }
    $channels = @($manifest.channels.PSObject.Properties | Where-Object { $_.MemberType -eq 'NoteProperty' })
    if ($channels.Count -ne 1) { throw 'La migración exige que el manifiesto RSA vigente contenga exactamente un canal.' }
    $entry = $channels[0].Value
    $sameVersionAndCount = [string]$entry.packVersion -ceq [string]$Baseline.version -and [int]$entry.modCount -eq @($Baseline.mods).Count
    if (!$sameVersionAndCount -or [string]$entry.packTomlSha256 -notmatch '^[0-9a-f]{64}$') { throw 'El manifiesto firmado remoto no coincide en versión o cantidad con el baseline Packwiz actual; no se crea un candidato de migración.' }
    if ([string]$channels[0].Name -ceq 'KxCraft' -and [string]$entry.packTomlUrl -ceq $script:KxPackTomlUrl) {
        if ([string]$entry.packTomlSha256 -cne [string]$Baseline.release.packTomlSha256) { throw 'El pin firmado del canal KxCraft no coincide con el baseline local actual.' }
        return [pscustomobject]@{ required = $false; currentSequence = [int]$manifest.sequence }
    }
    $oldUrl = $null
    if (![Uri]::TryCreate([string]$entry.packTomlUrl,[UriKind]::Absolute,[ref]$oldUrl) -or $oldUrl.Scheme -cne 'https' -or $oldUrl.Host -cne 'francho2002.github.io' -or $oldUrl.AbsolutePath -notmatch '^/kxcraft/pack/[a-z0-9-]+/pack\.toml$') { throw 'El canal firmado previo no es una ruta oficial válida de KxCraft.' }
    $remotePack = Get-KxRemoteTextSnapshot ([string]$entry.packTomlUrl) 65536
    if ($remotePack.sha256 -cne [string]$entry.packTomlSha256 -or (Get-KxTomlString $remotePack.text 'version') -cne [string]$Baseline.version -or (Get-KxTomlString $remotePack.text 'minecraft') -cne '1.21.1' -or (Get-KxTomlString $remotePack.text 'neoforge') -cne '21.1.265' -or (Get-KxTomlString $remotePack.text 'pack-format') -cne 'packwiz:1.1.0' -or (Get-KxTomlString $remotePack.text 'file') -cne 'index.toml' -or (Get-KxTomlString $remotePack.text 'hash-format') -cne 'sha256') { throw 'El pack.toml anterior no coincide con el hash RSA, versión, runtime ni formato del baseline actual.' }
    $remoteIndexHash = Get-KxTomlString $remotePack.text 'hash'
    $localIndexPath = Join-Path $Baseline.packRoot 'index.toml'
    if ($remoteIndexHash -cne (Get-KxSha256 $localIndexPath)) { throw 'El índice Packwiz del canal anterior no coincide con los 199 mods del baseline KxCraft.' }
    $indexUri = [Uri]::new($oldUrl,'index.toml')
    $remoteIndex = Get-KxRemoteTextSnapshot $indexUri.AbsoluteUri 4194304
    if ($remoteIndex.sha256 -cne $remoteIndexHash -or $remoteIndex.sha256 -cne (Get-KxSha256 $localIndexPath)) { throw 'El índice remoto del canal anterior no coincide byte por byte con el baseline KxCraft.' }
    $remoteIndexEntries = Get-KxIndexRecords $remoteIndex.text
    $remoteMods = @($remoteIndexEntries | Where-Object { $_.metafile -and $_.path -match '^mods/[^/]+\.jar\.pw\.toml$' })
    if ($remoteMods.Count -ne @($Baseline.mods).Count) { throw 'El índice remoto del canal anterior no contiene el conteo de mods aprobado.' }
    $releaseUri = [Uri]::new($oldUrl,'release.json')
    $remoteReleaseSnapshot = Get-KxRemoteTextSnapshot $releaseUri.AbsoluteUri 65536
    $remoteRelease = $remoteReleaseSnapshot.text | ConvertFrom-Json -ErrorAction Stop
    if ([string]$remoteRelease.state -cne 'PUBLISHED' -or [string]$remoteRelease.releaseVersion -cne [string]$Baseline.version -or [string]$remoteRelease.packTomlUrl -cne [string]$entry.packTomlUrl -or [string]$remoteRelease.packTomlSha256 -cne [string]$entry.packTomlSha256 -or [int]$remoteRelease.modCount -ne @($Baseline.mods).Count) { throw 'El gate release.json del canal anterior no coincide con el manifiesto firmado ni el baseline actual.' }
    return [pscustomobject]@{ required = $true; currentSequence = [int]$manifest.sequence }
}

function Get-KxNextUpdaterSequence([int]$CandidateSequence, [int]$PublishedSequence, [switch]$ForceAdvance) {
    if ($CandidateSequence -lt 1 -or $PublishedSequence -lt 1) { throw 'La secuencia firmada debe ser positiva.' }
    if ($ForceAdvance) {
        if ($PublishedSequence -gt $CandidateSequence) { throw 'La secuencia remota avanzó más allá del candidato; el rollback requiere revisión manual.' }
        return ([Math]::Max($CandidateSequence,$PublishedSequence) + 1)
    }
    if ($CandidateSequence -lt $PublishedSequence -or $CandidateSequence -gt ($PublishedSequence + 1)) { throw "La secuencia candidata $CandidateSequence no continúa la secuencia publicada $PublishedSequence." }
    if ($CandidateSequence -eq $PublishedSequence) { return ($PublishedSequence + 1) }
    return $CandidateSequence
}

function Assert-KxCandidateForSigning([string]$SiteRoot, [string]$ExpectedVersion, [int]$ExpectedModCount) {
    $packParent = Join-Path $SiteRoot 'pack'
    if (!(Test-Path -LiteralPath $packParent -PathType Container)) { throw 'El candidato no contiene site/pack.' }
    $channels = @(Get-ChildItem -LiteralPath $packParent -Directory -Force)
    if ($channels.Count -ne 1 -or $channels[0].Name -cne 'KxCraft') { throw 'El candidato previo a la firma debe contener exclusivamente site/pack/KxCraft/.' }
    $packRoot = Join-Path $packParent 'KxCraft'
    $checked = Assert-KxSnapshot ([pscustomobject]@{ packRoot = $packRoot })
    if ([string]$checked.release.releaseVersion -cne $ExpectedVersion -or [int]$checked.release.modCount -ne $ExpectedModCount) { throw 'La versión o el conteo de mods del candidato no coincide con el registro de revisión.' }
    return $checked
}

function Assert-KxCandidatePackage($Review, [string]$SourceHtmlPath = $null) {
    $candidateRoot = [IO.Path]::GetFullPath([string]$Review.candidateRoot)
    $candidatePrefix = [IO.Path]::GetFullPath($script:Paths.candidateRoot).TrimEnd('\') + '\'
    if (!$candidateRoot.StartsWith($candidatePrefix,[StringComparison]::OrdinalIgnoreCase)) { throw 'El paquete ZIP candidato está fuera del directorio privado permitido.' }
    $package = $Review.package
    if ($null -eq $package -or [string]$package.fileName -cne 'KxCraft.zip' -or [string]$package.sha256 -notmatch '^[0-9a-f]{64}$' -or [long]$package.length -le 0) { throw 'El candidato no registra un KxCraft.zip completo y fijado por SHA-256.' }
    $packageUrlMatch = [regex]::Match([string]$package.url,'^https://github\.com/Francho2002/kxcraft/releases/download/kxc-(\d+\.\d+\.\d+)(?:-final)?/KxCraft\.zip$')
    if (!$packageUrlMatch.Success -or $packageUrlMatch.Groups[1].Value -cne [string]$Review.version) { throw 'El ZIP candidato no usa su URL versionada e inmutable para la versión revisada.' }
    $expectedUrl = [string]$package.url
    $packagePath = [IO.Path]::GetFullPath([string]$package.path)
    $privateManagerRoot = [IO.Path]::GetFullPath((Join-Path $script:KxRoot 'distribution-v1\private-update-manager')).TrimEnd('\') + '\'
    if (!$packagePath.StartsWith($privateManagerRoot,[StringComparison]::OrdinalIgnoreCase) -or [IO.Path]::GetFileName($packagePath) -cne 'KxCraft.zip') { throw 'La ruta del ZIP candidato sale del área privada de preparación.' }
    if (!(Test-KxDownloadedHash $packagePath ([string]$package.sha256)) -or [long](Get-Item -LiteralPath $packagePath).Length -ne [long]$package.length) { throw 'Los bytes o el tamaño del ZIP candidato no coinciden con candidate.json.' }
    $packRoot = Join-Path ([string]$Review.siteRoot) 'pack\KxCraft'
    $gate = Read-KxJson (Join-Path $packRoot 'release.json')
    if ([string]$gate.releaseVersion -cne [string]$Review.version -or [string]$gate.packageVersion -cne [string]$Review.version -or [string]$gate.packageFileName -cne 'KxCraft.zip' -or [long]$gate.packageLength -ne [long]$package.length -or [string]$gate.packageSha256 -cne [string]$package.sha256 -or [string]$gate.packageUrl -cne $expectedUrl) { throw 'El ZIP candidato no coincide con el release.json que se publicará.' }
    $sourcePage = if ([string]::IsNullOrWhiteSpace($SourceHtmlPath)) { Join-Path $script:KxRoot 'web\public\index.html' } else { $SourceHtmlPath }
    $pagePackage = [pscustomobject]@{ url='https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip'; sha256=[string]$package.sha256 }
    foreach ($pagePath in @((Join-Path ([string]$Review.siteRoot) 'index.html'),$sourcePage)) {
        if (!(Test-Path -LiteralPath $pagePath -PathType Leaf)) { throw "Falta la página candidata para el paquete: $pagePath" }
        $page = [IO.File]::ReadAllText($pagePath)
        Assert-KxPublicPackagePinHtml $page $pagePackage ([string]$Review.version) $pagePath
    }
    return $package
}

function Test-KxRemoteBaseline($Snapshot) {
    $releaseUrl = [string]$script:KxConfig.urls.release
    $packUrl = [string]$script:KxConfig.urls.pack
    try {
        $releaseRemote = Invoke-RestMethod -Uri $releaseUrl -TimeoutSec 25 -Headers @{ 'Cache-Control' = 'no-cache'; 'User-Agent' = 'KxCraft-Updater-Manager/1.0' }
        if ($releaseRemote.state -cne 'PUBLISHED' -or $releaseRemote.releaseVersion -cne $Snapshot.version) { return $false }
        if ([string]$releaseRemote.packTomlSha256 -cne (Get-KxSha256 (Join-Path $Snapshot.packRoot 'pack.toml'))) { return $false }
        $temp = Join-Path ([IO.Path]::GetTempPath()) ('kx-pack-' + [Guid]::NewGuid().ToString('N') + '.toml')
        try {
            Invoke-WebRequest -Uri $packUrl -OutFile $temp -UseBasicParsing -TimeoutSec 25 -Headers @{ 'Cache-Control' = 'no-cache'; 'User-Agent' = 'KxCraft-Updater-Manager/1.0' }
            if ((Get-KxSha256 $temp) -cne [string]$releaseRemote.packTomlSha256) { return $false }
        }
        finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
        return $true
    }
    catch { throw "No se pudo comprobar el canal remoto actual en $releaseUrl. $($_.Exception.Message)" }
}

function Get-KxChangesAndSources($Baseline, $Profile, [string]$WorkRoot) {
    $changes = Get-KxChangeSet $Baseline $Profile
    $sourceRows = Get-KxSourceRows
    $sourceMap = @{}
    $binaryStage = Join-Path $WorkRoot 'binary-assets'
    $tempRoot = Join-Path $WorkRoot 'downloads'
    foreach ($record in @($changes.unchanged | ForEach-Object { $_.current }) + @($changes.added) + @($changes.updated | ForEach-Object { $_.current })) {
        $source = Get-KxSourceForRecord $record $Baseline $sourceRows $tempRoot $script:Paths.binaryAuthorization $binaryStage
        if ($null -eq $source) {
            $sourceMap[$record.filename] = [pscustomobject]@{ uploadPending = $false; url = $null; provider = $null; verified = $false; intervention = 'No apareció fuente directa exacta en el catálogo publicado, en la fuente previa ni en la API oficial de Modrinth/CurseForge.' }
        }
        else { $sourceMap[$record.filename] = $source }
    }
    return [pscustomobject]@{ changes = $changes; sources = $sourceMap; workRoot = $WorkRoot; binaryStage = $binaryStage }
}

function New-KxPackCandidate($Baseline, $Profile, $Prepared, [string]$CandidateRoot, [string]$Version) {
    $siteRoot = Join-Path $CandidateRoot 'site'
    if (Test-Path -LiteralPath $siteRoot) { throw "El candidato ya existe; no se sobrescribe: $siteRoot" }
    Copy-Item -LiteralPath $script:Paths.seedSiteRoot -Destination $siteRoot -Recurse
    $packRoot = Join-Path $siteRoot 'pack\KxCraft'
    if (Test-Path -LiteralPath $packRoot) { Remove-Item -LiteralPath $packRoot -Recurse -Force }
    Copy-Item -LiteralPath $Baseline.packRoot -Destination $packRoot -Recurse
    $modsPath = Join-Path $packRoot 'mods'
    [IO.Directory]::CreateDirectory($modsPath) | Out-Null
    foreach ($oldMeta in (Get-ChildItem -LiteralPath $modsPath -Filter '*.jar.pw.toml' -File)) { Remove-Item -LiteralPath $oldMeta.FullName -Force }
    foreach ($record in $Profile.records) {
        $source = Get-KxMapValue $Prepared.sources ([string]$record.filename)
        if ($null -eq $source -or !$source.verified -or $source.uploadPending -or !$source.url) { throw "Candidato bloqueado: fuente exacta pendiente para $($record.filename)." }
        Write-KxMeta (Join-Path $modsPath ($record.filename + '.pw.toml')) $record $source
    }
    Update-KxIndexAndPack $packRoot $Baseline $Profile.records $Prepared.sources $Version
    $sourceMapPath = Join-Path $CandidateRoot 'source-map.json'
    $rawCommit = [string]$Baseline.release.rawBinaryCommit
    $release = Update-KxRelease $packRoot $Baseline $Profile.records $Prepared.sources $Version 'CANDIDATE' $sourceMapPath $rawCommit
    return [pscustomobject]@{ root = $CandidateRoot; siteRoot = $siteRoot; packRoot = $packRoot; sourceMapPath = $sourceMapPath; version = $Version; changes = $Prepared.changes; profile = $Profile; sources = $Prepared.sources; binaryStage = $Prepared.binaryStage; release = $release.release }
}

function Show-KxChanges($Changes) {
    foreach ($label in @('added', 'updated', 'removed', 'unchanged', 'excluded')) {
        $rows = @($Changes.$label)
        Write-Host ("`n{0} ({1}):" -f $label.ToUpperInvariant(), $rows.Count)
        foreach ($row in $rows) {
            if ($label -ceq 'updated') { $old = $row.old; $cur = $row.current; Write-Host ("  {0} {1} v{2} -> {3} v{4}" -f $cur.name, $old.filename, $old.version, $cur.filename, $cur.version) }
            elseif ($label -ceq 'unchanged') { $cur = $row.current; Write-Host ("  {0} v{1} — sin cambios" -f $cur.name, $cur.version) }
            elseif ($label -ceq 'excluded') { Write-Host ("  {0} — server-only confirmado" -f $row.filename) }
            elseif ($label -ceq 'removed') { Write-Host ("  {0} v{1}" -f $row.name, $row.version) }
            else { Write-Host ("  {0} v{1}" -f $row.name, $row.version) }
        }
    }
}

function Invoke-KxPrepareUpdate {
    $baseline = Get-KxBaseline
    $profile = Get-KxProfileSnapshot $script:Paths.clientMods $script:Paths.exclusions
    $changes = Get-KxChangeSet $baseline $profile
    $remoteUpdater = Get-KxVerifiedRemoteUpdaterManifest
    $migration = Get-KxChannelMigrationDecision $remoteUpdater $baseline
    Show-KxChanges $changes
    $changeCount = $changes.added.Count + $changes.updated.Count + $changes.removed.Count
    if ($changeCount -eq 0 -and !$migration.required) { Write-Host 'No hay cambios respecto a la última versión publicada ni una migración de canal pendiente. No se creó un candidato.'; return }
    $nextVersion = if ($changeCount -eq 0 -and $migration.required) { [string]$baseline.version } else { Get-KxNextVersion $baseline.version }
    $candidateName = $nextVersion + '-' + [DateTime]::UtcNow.ToString('yyyyMMddTHHmmssZ')
    $candidateRoot = Join-Path $script:Paths.candidateRoot $candidateName
    [IO.Directory]::CreateDirectory($candidateRoot) | Out-Null
    $tempRoot = Join-Path $candidateRoot 'source-checks'
    $prepared = Get-KxChangesAndSources $baseline $profile $candidateRoot
    $blockers = New-Object System.Collections.Generic.List[string]
    foreach ($row in @($profile.records | Where-Object { $null -eq (Get-KxMapValue $prepared.sources ([string]$_.filename)) -or !(Get-KxMapValue $prepared.sources ([string]$_.filename)).verified -or !(Get-KxMapValue $prepared.sources ([string]$_.filename)).clientSideVerified -or (Get-KxMapValue $prepared.sources ([string]$_.filename)).serverOnly })) {
        $source = Get-KxMapValue $prepared.sources ([string]$row.filename)
        $why = if ($null -eq $source) { 'sin fuente exacta verificada ni autorización de binario propio' } elseif ($source.serverOnly) { 'metadata oficial declara que no admite cliente; retirarlo del perfil o resolver la selección antes de preparar' } elseif (!$source.clientSideVerified) { 'no se pudo acreditar el lado cliente en metadata oficial' } else { [string]$source.intervention }
        $blockers.Add(("{0} v{1} SHA-256 {2}: {3}" -f $row.filename, $row.version, $row.sha256, $why))
    }
    $uploads = @($prepared.sources.Values | Where-Object { $_.uploadPending })
    if ($blockers.Count -gt 0) {
        $report = [pscustomobject]@{ schemaVersion = 1; status = 'BLOCKED'; version = $nextVersion; blockers = @($blockers.ToArray()); changes = $changes; excluded = $profile.excluded; createdAtUtc = [DateTime]::UtcNow.ToString('o') }
        Write-KxJsonAtomic (Join-Path $candidateRoot 'review.json') $report
        Write-Host "Preparación bloqueada únicamente por estos archivos:" -ForegroundColor Yellow
        foreach ($blocker in $blockers) { Write-Host ("  - {0}" -f $blocker) }
        return
    }
    $siteRoot = $null
    if ($uploads.Count -eq 0) {
        $candidate = New-KxPackCandidate $baseline $profile $prepared $candidateRoot $nextVersion
        $siteRoot = $candidate.siteRoot
        $snapshotCheck = Assert-KxCandidateForSigning $siteRoot $nextVersion $profile.records.Count
    }
    $review = [pscustomobject]@{
        schemaVersion = 1; status = if ($uploads.Count -gt 0) { 'READY_PENDING_AUTHORIZED_BINARY_COMMIT' } else { 'READY' }
        version = $nextVersion; candidateRoot = $candidateRoot; siteRoot = $siteRoot
        baselineVersion = $baseline.version; baselinePackRoot = $baseline.packRoot
        channelMigration = [bool]$migration.required; signedSequenceBaseline = [int]$migration.currentSequence
        profilePath = $profile.profilePath; profileRecords = @($profile.records); excluded = @($profile.excluded)
        sources = $prepared.sources; changes = $changes; uploadCount = $uploads.Count
        releaseCommit = $baseline.release.rawBinaryCommit; createdAtUtc = [DateTime]::UtcNow.ToString('o')
    }
    Write-KxJsonAtomic (Join-Path $candidateRoot 'candidate.json') $review
    Write-KxJsonAtomic (Join-Path (Split-Path -Parent $script:Paths.candidateRoot) 'active-candidate.json') ([pscustomobject]@{ candidate = $candidateRoot; version = $nextVersion })
    Write-Host ("Candidato {0}: {1}; uploads autorizados pendientes: {2}." -f $nextVersion, $review.status, $uploads.Count) -ForegroundColor Green
    if ($siteRoot) { Write-Host ("Validación local: PASS; sitio candidato: {0}" -f $siteRoot) }
}

function Invoke-KxGhApi([string]$Method, [string]$Endpoint, $Body = $null) {
    $gh = Get-Command gh -ErrorAction SilentlyContinue
    if ($null -eq $gh) { throw 'No se encontró GitHub CLI (gh). Instalalo y ejecutá gh auth login.' }
    $args = @('api', '--hostname', 'github.com', '--method', $Method)
    $temp = $null
    if ($null -ne $Body) {
        $temp = Join-Path ([IO.Path]::GetTempPath()) ('kx-gh-api-' + [Guid]::NewGuid().ToString('N') + '.json')
        Write-KxJsonAtomic $temp $Body
        $args += @('--input', $temp)
    }
    $args += $Endpoint
    try {
        $response = & $gh.Source @args 2>&1
        if ($LASTEXITCODE -ne 0) { throw ("GitHub API {0} {1} falló: {2}" -f $Method, $Endpoint, (($response | Out-String).Trim())) }
        $text = ($response | Out-String).Trim()
        if ([string]::IsNullOrWhiteSpace($text)) { return $null }
        return ($text | ConvertFrom-Json)
    }
    finally { if ($temp -and (Test-Path -LiteralPath $temp)) { Remove-Item -LiteralPath $temp -Force } }
}

function Get-KxReleasePackageRecord([string]$Tag) {
    if ($Tag -notmatch '^kxc-\d+\.\d+\.\d+(?:-final)?$') { throw "Etiqueta de release KxCraft inválida: $Tag" }
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $release = Invoke-KxGhApi 'GET' ("repos/{0}/releases/tags/{1}" -f $repo, [Uri]::EscapeDataString($Tag))
    if ($null -eq $release -or [string]$release.tag_name -cne $Tag -or [bool]$release.draft) { throw "La release KxCraft $Tag no existe públicamente o todavía es un borrador." }
    $assets = @($release.assets | Where-Object { [string]$_.name -ceq 'KxCraft.zip' })
    if ($assets.Count -ne 1) { throw "La release $Tag debe contener exactamente un asset KxCraft.zip." }
    $expectedUrl = 'https://github.com/Francho2002/kxcraft/releases/download/' + $Tag + '/KxCraft.zip'
    if ([string]$assets[0].browser_download_url -cne $expectedUrl) { throw "La URL pública del KxCraft.zip de $Tag no es la URL inmutable esperada." }
    return [pscustomobject]@{ release=$release; asset=$assets[0]; url=$expectedUrl; tag=$Tag }
}

function Confirm-KxReleasePackage($Package, [bool]$ExpectedPrerelease = $false) {
    if ([string]$Package.fileName -cne 'KxCraft.zip' -or [long]$Package.length -le 0 -or [string]$Package.sha256 -notmatch '^[0-9a-f]{64}$') { throw 'El pin local de KxCraft.zip es inválido.' }
    $uri = [Uri]([string]$Package.url)
    if ($uri.Scheme -cne 'https' -or $uri.Host -cne 'github.com' -or $uri.AbsolutePath -notmatch '^/Francho2002/kxcraft/releases/download/(?<tag>kxc-\d+\.\d+\.\d+(?:-final)?)/KxCraft\.zip$') { throw 'El asset ZIP debe usar una URL de release KxCraft versionada e inmutable.' }
    $tag = $Matches.tag
    if ($Package.PSObject.Properties['tag'] -and [string]$Package.tag -cne $tag) { throw 'El tag del pin local no coincide con la URL inmutable del paquete.' }
    if ($Package.PSObject.Properties['path'] -and !(Test-KxDownloadedHash ([string]$Package.path) ([string]$Package.sha256))) { throw 'El KxCraft.zip local no coincide con su pin SHA-256.' }
    if ($Package.PSObject.Properties['path'] -and [long](Get-Item -LiteralPath ([string]$Package.path)).Length -ne [long]$Package.length) { throw 'El tamaño local del KxCraft.zip no coincide con su pin.' }
    $releaseRecord = Get-KxReleasePackageRecord $tag
    if ([bool]$releaseRecord.release.prerelease -ne $ExpectedPrerelease -or [long]$releaseRecord.asset.size -ne [long]$Package.length) { throw "La release $tag no está en el estado esperado o su tamaño no coincide con el ZIP candidato." }
    $temp = Join-Path ([IO.Path]::GetTempPath()) ('kx-package-verify-' + [Guid]::NewGuid().ToString('N') + '.zip')
    try {
        $null = Invoke-KxWebRequestWithRetry ([string]$Package.url) $temp 240 @{ 'Cache-Control'='no-cache, no-store'; Pragma='no-cache'; 'User-Agent'='KxCraft-Updater-Manager/1.0' }
        $length = [long](Get-Item -LiteralPath $temp).Length
        $hash = Get-KxSha256 $temp
        if ($length -ne [long]$Package.length -or $hash -cne [string]$Package.sha256) { throw "El KxCraft.zip remoto no coincide con el pin: bytes=$length SHA-256=$hash." }
    }
    finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
    return [pscustomobject]@{ verified=$true; tag=$tag; url=[string]$Package.url; length=[long]$Package.length; sha256=[string]$Package.sha256; prerelease=[bool]$ExpectedPrerelease }
}

function Promote-KxReleasePackageToLatest($Package, [string]$ExpectedPreviousTag = '') {
    $tag = if ($Package.PSObject.Properties['tag']) { [string]$Package.tag } else { '' }
    if ([string]::IsNullOrWhiteSpace($tag)) {
        $uri = [Uri]([string]$Package.url)
        if ($uri.AbsolutePath -notmatch '^/Francho2002/kxcraft/releases/download/(?<tag>kxc-\d+\.\d+\.\d+(?:-final)?)/KxCraft\.zip$') { throw 'No se pudo obtener el tag versionado del ZIP candidato.' }
        $tag = $Matches.tag
    }
    if ([string]$Package.fileName -cne 'KxCraft.zip' -or [long]$Package.length -le 0 -or [string]$Package.sha256 -notmatch '^[0-9a-f]{64}$' -or [string]$Package.url -cne ('https://github.com/Francho2002/kxcraft/releases/download/' + $tag + '/KxCraft.zip')) { throw 'El pin de KxCraft.zip no coincide con una URL versionada válida.' }
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $lastPatchError = $null
    for ($attempt = 1; $attempt -le 2; $attempt++) {
        $record = Get-KxReleasePackageRecord $tag
        if ([long]$record.asset.size -ne [long]$Package.length -or [string]$record.asset.browser_download_url -cne [string]$Package.url) { throw 'El asset versionado cambió de tamaño o URL durante la promoción.' }
        $latest = Invoke-KxGhApi 'GET' ("repos/{0}/releases/latest" -f $repo)
        if ([string]$latest.tag_name -ceq $tag) {
            if ([bool]$record.release.prerelease) { throw 'GitHub informa la release como latest, pero aún la marca prerelease.' }
            $latestAssets = @($latest.assets | Where-Object { [string]$_.name -ceq 'KxCraft.zip' })
            if ($latestAssets.Count -ne 1 -or [long]$latestAssets[0].size -ne [long]$Package.length -or [string]$latestAssets[0].browser_download_url -cne [string]$Package.url) { throw 'El KxCraft.zip de releases/latest no coincide con la release versionada aprobada.' }
            return [pscustomobject]@{ tag=$tag; latestUrl='https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip'; versionedUrl=[string]$Package.url; length=[long]$Package.length; sha256=[string]$Package.sha256; reconciled=($null -ne $lastPatchError) }
        }
        if (![string]::IsNullOrWhiteSpace($ExpectedPreviousTag) -and [string]$latest.tag_name -cne $ExpectedPreviousTag) { throw "La release latest cambió a $($latest.tag_name), que no es ni el candidato $tag ni el baseline esperado $ExpectedPreviousTag." }
        try {
            $null = Invoke-KxGhApi 'PATCH' ("repos/{0}/releases/{1}" -f $repo, [long]$record.release.id) ([pscustomobject]@{ prerelease=$false; make_latest='true' })
        } catch { $lastPatchError = $_ }
        # Always reconcile after PATCH, including timeouts that may have happened
        # after GitHub applied the request. Retry only if latest still points to
        # the expected baseline; never blindly overwrite a newer release.
        $afterRecord = Get-KxReleasePackageRecord $tag
        $afterLatest = Invoke-KxGhApi 'GET' ("repos/{0}/releases/latest" -f $repo)
        if ([string]$afterLatest.tag_name -ceq $tag) {
            if ([bool]$afterRecord.release.prerelease) { throw 'GitHub apunta a la release candidata, pero aún la marca prerelease.' }
            $afterAssets = @($afterLatest.assets | Where-Object { [string]$_.name -ceq 'KxCraft.zip' })
            if ($afterAssets.Count -ne 1 -or [long]$afterAssets[0].size -ne [long]$Package.length -or [string]$afterAssets[0].browser_download_url -cne [string]$Package.url) { throw 'El KxCraft.zip de releases/latest no coincide tras la promoción.' }
            return [pscustomobject]@{ tag=$tag; latestUrl='https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip'; versionedUrl=[string]$Package.url; length=[long]$Package.length; sha256=[string]$Package.sha256; reconciled=($null -ne $lastPatchError) }
        }
        if (![string]::IsNullOrWhiteSpace($ExpectedPreviousTag) -and [string]$afterLatest.tag_name -cne $ExpectedPreviousTag) { throw "La promoción dejó latest en $($afterLatest.tag_name), que no es el candidato ni el baseline esperado." }
        if ($attempt -eq 2) {
            $detail = if ($null -ne $lastPatchError) { $lastPatchError.Exception.Message } else { 'latest sigue apuntando al baseline después de dos comprobaciones' }
            throw "No se pudo confirmar la promoción de $tag tras reconciliar el estado remoto: $detail"
        }
    }
    throw "GitHub no promovió $tag como release latest."
}

function Get-KxRemoteHead {
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $response = Invoke-KxGhApi 'GET' ("repos/{0}/git/ref/heads/{1}" -f $repo, $script:KxConfig.github.branch)
    return [string]$response.object.sha
}

function New-KxRemoteCommit([string]$Message, $FileMap, [string]$ExpectedHead = '') {
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $head = Get-KxRemoteHead
    if (![string]::IsNullOrWhiteSpace($ExpectedHead) -and $head -cne $ExpectedHead) { throw 'La rama remota cambió mientras se preparaba el commit de páginas; no se sobrescribió contenido nuevo.' }
    $commitInfo = Invoke-KxGhApi 'GET' ("repos/{0}/git/commits/{1}" -f $repo, $head)
    $treeItems = New-Object System.Collections.Generic.List[object]
    foreach ($entry in $FileMap) {
        $localPath = [string]$entry.localPath
        $relative = [string]$entry.repositoryPath
        if ($relative.StartsWith('/') -or $relative -match '(^|/)\.\.?(/|$)' -or $relative.Contains(':')) { throw "Ruta insegura para el commit: $relative" }
        if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { throw "Archivo a publicar inexistente: $localPath" }
        $bytes = [IO.File]::ReadAllBytes($localPath)
        if ($entry.binary -and $bytes.Length -gt [int]$script:KxConfig.github.maxRestBinaryBytes) { throw "$relative supera el límite seguro de carga REST configurado. Requiere intervención para un método de carga autorizado; no se intentó publicar." }
        $body = [pscustomobject]@{ content = [Convert]::ToBase64String($bytes); encoding = 'base64' }
        $blob = Invoke-KxGhApi 'POST' ("repos/{0}/git/blobs" -f $repo) $body
        $treeItems.Add([pscustomobject]@{ path = $relative; mode = '100644'; type = 'blob'; sha = [string]$blob.sha })
    }
    $tree = Invoke-KxGhApi 'POST' ("repos/{0}/git/trees" -f $repo) ([pscustomobject]@{ base_tree = [string]$commitInfo.tree.sha; tree = @($treeItems.ToArray()) })
    if ($tree.truncated) { throw 'GitHub devolvió un árbol truncado; se cancela la publicación.' }
    $commit = Invoke-KxGhApi 'POST' ("repos/{0}/git/commits" -f $repo) ([pscustomobject]@{ message = $Message; tree = [string]$tree.sha; parents = @($head) })
    # force=false: GitHub rejects a non-fast-forward update and preserves a concurrent commit.
    $null = Invoke-KxGhApi 'PATCH' ("repos/{0}/git/refs/heads/{1}" -f $repo, $script:KxConfig.github.branch) ([pscustomobject]@{ sha = [string]$commit.sha; force = $false })
    return [string]$commit.sha
}

function Get-KxRemoteTree([string]$Head) {
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $commit = Invoke-KxGhApi 'GET' ("repos/{0}/git/commits/{1}" -f $repo, $Head)
    return Invoke-KxGhApi 'GET' ("repos/{0}/git/trees/{1}?recursive=1" -f $repo, $commit.tree.sha)
}

function Get-KxPackFileMap([string]$PackRoot, [switch]$IncludeDeletes) {
    $prefix = [string]$script:KxConfig.github.repositoryPackPrefix
    $desired = New-Object System.Collections.Generic.List[object]
    foreach ($file in (Get-ChildItem -LiteralPath $PackRoot -Recurse -File -Force)) {
        $baseFull = [IO.Path]::GetFullPath($PackRoot).TrimEnd('\') + '\'
        $full = [IO.Path]::GetFullPath($file.FullName)
        if (!$full.StartsWith($baseFull, [StringComparison]::OrdinalIgnoreCase)) { throw "Archivo fuera del pack root: $($file.FullName)" }
        $relative = $full.Substring($baseFull.Length).Replace('\', '/')
        if ($relative -match '(^|/)\.\.?(/|$)' -or $relative -match '(?i)(^|/)(.env|.*.key|.*.p12|.*.pem)$' -or $relative -match '(?i)\.(jar|zip|mca|nbt)$') { throw "Archivo no permitido en Packwiz candidato: $relative" }
        $desired.Add([pscustomobject]@{ localPath = $file.FullName; repositoryPath = ($prefix + '/' + $relative); binary = $false })
    }
    if (!$IncludeDeletes) { return @($desired.ToArray()) }
    $head = Get-KxRemoteHead
    $tree = Get-KxRemoteTree $head
    $desiredSet = @{}; foreach ($item in $desired) { $desiredSet[$item.repositoryPath] = $true }
    $deletes = New-Object System.Collections.Generic.List[object]
    foreach ($item in $tree.tree) {
        if ($item.type -ceq 'blob' -and $item.path.StartsWith($prefix + '/', [StringComparison]::OrdinalIgnoreCase) -and !$desiredSet.ContainsKey([string]$item.path)) {
            $deletes.Add([pscustomobject]@{ path = [string]$item.path; mode = '100644'; type = 'blob'; sha = $null })
        }
    }
    return [pscustomobject]@{ files = @($desired.ToArray()); deletes = @($deletes.ToArray()) }
}

function Publish-KxPackSnapshot([string]$PackRoot, [string]$Message, [object[]]$AdditionalFileMap = @()) {
    if ([IO.Path]::GetFileName([IO.Path]::GetFullPath($PackRoot)) -cne 'KxCraft' -or [IO.Path]::GetFileName([IO.Path]::GetDirectoryName([IO.Path]::GetFullPath($PackRoot))) -cne 'pack') { throw 'El publicador solo admite el canal permanente site/pack/KxCraft/.' }
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $head = Get-KxRemoteHead
    $commitInfo = Invoke-KxGhApi 'GET' ("repos/{0}/git/commits/{1}" -f $repo, $head)
    $tree = Invoke-KxGhApi 'GET' ("repos/{0}/git/trees/{1}?recursive=1" -f $repo, $commitInfo.tree.sha)
    if ($tree.truncated) { throw 'No se publican manifiestos con un árbol GitHub incompleto/truncado.' }
    $fileMap = Get-KxPackFileMap $PackRoot
    $desired = @{}; foreach ($file in $fileMap) { $desired[$file.repositoryPath] = $true }
    $treeItems = New-Object System.Collections.Generic.List[object]
    foreach ($item in $fileMap) {
        $bytes = [IO.File]::ReadAllBytes($item.localPath)
        $blob = Invoke-KxGhApi 'POST' ("repos/{0}/git/blobs" -f $repo) ([pscustomobject]@{ content = [Convert]::ToBase64String($bytes); encoding = 'base64' })
        $treeItems.Add([pscustomobject]@{ path = $item.repositoryPath; mode = '100644'; type = 'blob'; sha = [string]$blob.sha })
    }
    $allowedAdditionalPaths = @(
        'site/index.html','site/updater/manifest.json','site/updater/manifest.sig',
        '.github/scripts/Validate-GitHubPagesPackwizSnapshot.ps1','.github/workflows/deploy-pages.yml',
        '.github/scripts/kxcraft-updater-public-key.spki.base64',
        'tools/distribution/KxCraft-Bootstrap.ps1',
        'tools/distribution/updater/KxCraft-Updater.ps1',
        'tools/distribution/updater/Build-KxCraftUpdaterSource.ps1',
        'tools/distribution/updater/Sign-KxCraftUpdaterPublishedManifest.ps1',
        'tools/distribution/updater/public-key.csp.base64',
        'tools/distribution/Build-KxCraftSelfUpdatingPackages.ps1',
        'tools/distribution/Publicar-KxCraft.ps1',
        'tools/packwiz/KxCraft-PreLaunch.ps1',
        'tools/packwiz/KxCraft-ManagedFiles.ps1',
        'tools/packwiz/Prism-PreLaunchCommand.template.txt',
        'web/public/index.html'
    )
    $additionalPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    foreach ($item in $AdditionalFileMap) {
        $relative = [string]$item.repositoryPath
        if ($relative -cnotin $allowedAdditionalPaths -or $relative -match '(^|/)\.\.?(/|$)' -or $relative -match '(?i)(^|/)(\.env|.*\.key|.*\.p12|.*\.pem)$') { throw "Invalid additional KxCraft release path: $relative" }
        if (!$additionalPaths.Add($relative) -or $desired.ContainsKey($relative)) { throw "Duplicate KxCraft release path: $relative" }
        $localPath = [string]$item.localPath
        if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { throw "Additional public release file is missing: $localPath" }
        $bytes = [IO.File]::ReadAllBytes($localPath)
        if ($item.binary -and $bytes.Length -gt [int]$script:KxConfig.github.maxRestBinaryBytes) { throw "$relative exceeds the configured binary upload limit." }
        $blob = Invoke-KxGhApi 'POST' ("repos/{0}/git/blobs" -f $repo) ([pscustomobject]@{ content = [Convert]::ToBase64String($bytes); encoding = 'base64' })
        $treeItems.Add([pscustomobject]@{ path = $relative; mode = '100644'; type = 'blob'; sha = [string]$blob.sha })
    }
    $prefix = [string]$script:KxConfig.github.repositoryPackPrefix
    foreach ($item in $tree.tree) {
        if ($item.type -ceq 'blob' -and $item.path.StartsWith('site/pack/', [StringComparison]::OrdinalIgnoreCase) -and !$desired.ContainsKey([string]$item.path)) {
            $treeItems.Add([pscustomobject]@{ path = [string]$item.path; mode = '100644'; type = 'blob'; sha = $null })
        }
    }
    $newTree = Invoke-KxGhApi 'POST' ("repos/{0}/git/trees" -f $repo) ([pscustomobject]@{ base_tree = [string]$commitInfo.tree.sha; tree = @($treeItems.ToArray()) })
    if ($newTree.truncated) { throw 'GitHub devolvió un árbol truncado para manifiestos.' }
    $newCommit = Invoke-KxGhApi 'POST' ("repos/{0}/git/commits" -f $repo) ([pscustomobject]@{ message = $Message; tree = [string]$newTree.sha; parents = @($head) })
    $null = Invoke-KxGhApi 'PATCH' ("repos/{0}/git/refs/heads/{1}" -f $repo, $script:KxConfig.github.branch) ([pscustomobject]@{ sha = [string]$newCommit.sha; force = $false })
    return [string]$newCommit.sha
}

function Get-KxRemoteRepoFile([string]$RepositoryPath, [string]$Ref) {
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $encoded = [Uri]::EscapeDataString($RepositoryPath).Replace('%2F', '/')
    try { return Invoke-KxGhApi 'GET' ("repos/{0}/contents/{1}?ref={2}" -f $repo, $encoded, $Ref) }
    catch {
        $message = [string]$_.Exception.Message
        if ($message -match '(?i)(?:HTTP\s+404|404\s+Not Found|Not Found\s*\(HTTP 404\))') { return $null }
        throw
    }
}

function Get-KxPagesReleaseControlFiles {
    $validatorPath = [string]$script:KxConfig.github.validatorPath
    $workflowPath = [string]$script:KxConfig.github.pagesWorkflowPath
    if ($validatorPath -cne '.github/scripts/Validate-GitHubPagesPackwizSnapshot.ps1' -or $workflowPath -cne '.github/workflows/deploy-pages.yml') { throw 'Pages validator/workflow paths are not the approved KxCraft release controls.' }
    $validator = Join-Path $script:KxRoot $validatorPath.Replace('/', '\')
    $workflow = Join-Path $script:KxRoot $workflowPath.Replace('/', '\')
    foreach ($file in @($validator,$workflow)) { if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw "Missing Pages release control: $file" } }
    $validatorText = [IO.File]::ReadAllText($validator)
    if ($validatorText -notmatch 'channels\s*=\s*@\(''KxCraft''\)' -or !$validatorText.Contains('Only site/pack/KxCraft/ may exist')) { throw 'The Pages validator does not enforce the unique KxCraft channel.' }
    $workflowText = [IO.File]::ReadAllText($workflow)
    $requiredWorkflowText = @(
        'rsync -a --exclude=''/pack/'' site/ pages-artifact/',
        'rsync -a site/pack/KxCraft/ pages-artifact/pack/KxCraft/',
        'Validate-GitHubPagesPackwizSnapshot',
        'actions/upload-pages-artifact@v4',
        'actions/deploy-pages@v4'
    )
    foreach ($required in $requiredWorkflowText) { if (!$workflowText.Contains($required)) { throw "Pages workflow is missing its single-channel staging guard: $required" } }
    if ($workflowText -match '(?m)^\s*path:\s*site/\s*$' -or $workflowText -notmatch '(?m)^\s*path:\s*pages-artifact/\s*$') { throw 'Pages workflow must upload only the filtered pages-artifact/ directory.' }
    $routeSources = @(
        '.github/scripts/kxcraft-updater-public-key.spki.base64',
        'tools/distribution/KxCraft-Bootstrap.ps1',
        'tools/distribution/updater/KxCraft-Updater.ps1',
        'tools/distribution/updater/Build-KxCraftUpdaterSource.ps1',
        'tools/distribution/updater/Sign-KxCraftUpdaterPublishedManifest.ps1',
        'tools/distribution/Build-KxCraftSelfUpdatingPackages.ps1',
        'tools/distribution/Publicar-KxCraft.ps1',
        'tools/packwiz/KxCraft-PreLaunch.ps1',
        'tools/packwiz/KxCraft-ManagedFiles.ps1',
        'tools/packwiz/Prism-PreLaunchCommand.template.txt',
        'tools/distribution/updater/public-key.csp.base64',
        'web/public/index.html'
    )
    $permanentUrl = 'https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml'
    $retiredTokens = @(('private-' + '3players'), ('managed-' + '3players'))
    $files = [Collections.Generic.List[object]]::new()
    $files.Add([pscustomobject]@{ localPath=$validator; repositoryPath=$validatorPath; binary=$false })
    $files.Add([pscustomobject]@{ localPath=$workflow; repositoryPath=$workflowPath; binary=$false })
    foreach ($relative in $routeSources) {
        $localPath = Join-Path $script:KxRoot $relative.Replace('/', '\')
        if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { throw "Missing active KxCraft route source: $relative" }
        $content = [IO.File]::ReadAllText($localPath)
        foreach ($retired in $retiredTokens) { if ($content.Contains($retired)) { throw "Retired Packwiz channel remains in active source: $relative" } }
        if ($relative -in @(
            'tools/distribution/KxCraft-Bootstrap.ps1',
            'tools/distribution/updater/KxCraft-Updater.ps1',
            'tools/distribution/updater/Build-KxCraftUpdaterSource.ps1',
            'tools/distribution/updater/Sign-KxCraftUpdaterPublishedManifest.ps1',
            'tools/distribution/Build-KxCraftSelfUpdatingPackages.ps1',
            'tools/distribution/Publicar-KxCraft.ps1',
            'tools/packwiz/KxCraft-PreLaunch.ps1',
            'tools/packwiz/Prism-PreLaunchCommand.template.txt'
        ) -and !$content.Contains($permanentUrl)) { throw "Permanent Packwiz URL is missing from active source: $relative" }
        $files.Add([pscustomobject]@{ localPath=$localPath; repositoryPath=$relative; binary=$false })
    }
    return @($files.ToArray())
}
function Wait-KxPagesDeployment([string]$Commit, [int]$TimeoutSeconds) {
    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $deadline = [DateTime]::UtcNow.AddSeconds($TimeoutSeconds)
    do {
        $runs = Invoke-KxGhApi 'GET' ("repos/{0}/actions/workflows/{1}/runs?head_sha={2}&per_page=5" -f $repo, [Uri]::EscapeDataString([string]$script:KxConfig.github.pagesWorkflow), $Commit)
        $run = @($runs.workflow_runs | Where-Object { $_.head_sha -ceq $Commit }) | Select-Object -First 1
        if ($null -ne $run -and $run.status -ceq 'completed') {
            if ($run.conclusion -cne 'success') { throw "GitHub Pages falló: $($run.html_url) (conclusion=$($run.conclusion))." }
            return [string]$run.html_url
        }
        Start-Sleep -Seconds 5
    } while ([DateTime]::UtcNow -lt $deadline)
    throw "Timeout esperando el workflow Pages para $Commit. El último manifiesto publicado no debe considerarse verificado."
}

function Assert-KxRemote404([string]$Uri) {
    $request = [Net.HttpWebRequest]::Create([Uri]$Uri)
    $request.Method = 'GET'
    $request.Timeout = 45000
    $request.ReadWriteTimeout = 45000
    $request.UserAgent = 'KxCraft-Updater-Manager/1.0'
    $request.Headers['Cache-Control'] = 'no-cache'
    try {
        $response = $request.GetResponse()
        $status = [int]$response.StatusCode
        $response.Dispose()
        if ($status -eq 404) { return }
        throw "Se esperaba HTTP 404 para la ruta retirada, pero $Uri devolvió HTTP $status."
    }
    catch [Net.WebException] {
        $response = $_.Exception.Response
        if ($null -eq $response) { throw }
        $status = [int]$response.StatusCode
        $response.Dispose()
        if ($status -eq 404) { return }
        throw "La ruta retirada $Uri devolvió HTTP $status en vez de 404."
    }
}

function Verify-KxLatestReleasePackage([string]$ExpectedSha256, [long]$ExpectedLength) {
    if ($ExpectedSha256 -notmatch '^[0-9a-f]{64}$' -or $ExpectedLength -le 0) { throw 'El pin del KxCraft.zip esperado para releases/latest es inválido.' }
    $uri = 'https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip'
    $temp = Join-Path ([IO.Path]::GetTempPath()) ('kx-latest-package-' + [Guid]::NewGuid().ToString('N') + '.zip')
    try {
        $null = Invoke-KxWebRequestWithRetry $uri $temp 180 @{ 'Cache-Control'='no-cache'; 'User-Agent'='KxCraft-Updater-Manager/1.0' }
        $length = [long](Get-Item -LiteralPath $temp).Length
        $hash = Get-KxSha256 $temp
        if ($length -ne $ExpectedLength -or $hash -cne $ExpectedSha256) { throw "releases/latest/download/KxCraft.zip no coincide: bytes=$length SHA-256=$hash." }
        return [pscustomobject]@{ url=$uri; length=$length; sha256=$hash }
    }
    finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
}

function Verify-KxRemoteSnapshot($Candidate, [string]$Commit, [bool]$VerifyAllJars) {
    $base = [string]$script:KxConfig.urls.packDirectory
    $headers = @{ 'Cache-Control' = 'no-cache'; 'User-Agent' = 'KxCraft-Updater-Manager/1.0' }
    $releaseTemp = Join-Path ([IO.Path]::GetTempPath()) ('kx-release-' + [Guid]::NewGuid().ToString('N'))
    try {
        $null = Invoke-KxWebRequestWithRetry ($base + 'release.json') $releaseTemp 45 $headers
        $releaseRemote = [IO.File]::ReadAllText($releaseTemp) | ConvertFrom-Json
    }
    finally { if (Test-Path -LiteralPath $releaseTemp) { Remove-Item -LiteralPath $releaseTemp -Force } }
    if ($releaseRemote.state -cne 'PUBLISHED' -or $releaseRemote.releaseVersion -cne $Candidate.version) { throw 'release.json remoto no refleja la versión publicada.' }
    $packageVersion = if ($releaseRemote.PSObject.Properties['packageVersion'] -and ![string]::IsNullOrWhiteSpace([string]$releaseRemote.packageVersion)) { [string]$releaseRemote.packageVersion } else { [string]$Candidate.version }
    $expectedPackagePattern = '^https://github\.com/Francho2002/kxcraft/releases/download/kxc-' + [regex]::Escape($packageVersion) + '(?:-final)?/KxCraft\.zip$'
    $expectedPackageUrl = [string]$releaseRemote.packageUrl
    $candidatePackageUrl = if ($null -ne $Candidate.PSObject.Properties['package']) { [string]$Candidate.package.url } else { $expectedPackageUrl }
    if ([string]$releaseRemote.packageFileName -cne 'KxCraft.zip' -or [long]$releaseRemote.packageLength -le 0 -or [string]$releaseRemote.packageSha256 -notmatch '^[0-9a-f]{64}$' -or $expectedPackageUrl -notmatch $expectedPackagePattern -or $expectedPackageUrl -cne $candidatePackageUrl) { throw 'release.json remoto no fija el KxCraft.zip exacto de esta versión.' }
    foreach ($relative in @('pack.toml', 'index.toml', 'release.json')) {
        $remotePath = Join-Path $Candidate.packRoot $relative
        $uri = $base + $relative
        $temp = Join-Path ([IO.Path]::GetTempPath()) ('kx-verify-' + [Guid]::NewGuid().ToString('N'))
        try {
            $null = Invoke-KxWebRequestWithRetry $uri $temp 45 $headers
            if ((Get-KxSha256 $temp) -cne (Get-KxSha256 $remotePath)) { throw "Hash remoto distinto para $relative." }
        }
        finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
    }
    $entries = Get-KxIndexRecords ([IO.File]::ReadAllText((Join-Path $Candidate.packRoot 'index.toml')))
    foreach ($entry in $entries) {
        $local = Join-Path $Candidate.packRoot ($entry.path.Replace('/', [IO.Path]::DirectorySeparatorChar))
        $temp = Join-Path ([IO.Path]::GetTempPath()) ('kx-meta-' + [Guid]::NewGuid().ToString('N'))
        try {
            $null = Invoke-KxWebRequestWithRetry ($base + $entry.path) $temp 45 $headers
            if ((Get-KxSha256 $temp) -cne $entry.hash -or (Get-KxSha256 $local) -cne $entry.hash) { throw "Hash remoto/local distinto para $($entry.path)." }
        }
        finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
    }
    $changedNames = @{}
    foreach ($row in $Candidate.changes.added) { $changedNames[[string]$row.filename] = $true }
    foreach ($row in $Candidate.changes.updated) { $changedNames[[string]$row.current.filename] = $true }
    foreach ($record in $Candidate.profileRecords) {
        $source = Get-KxMapValue $Candidate.sources ([string]$record.filename)
        if ($VerifyAllJars -or $changedNames.ContainsKey([string]$record.filename)) {
            $null = Confirm-KxRemoteSource ([string]$source.url) ([string]$record.sha256) (Join-Path ([IO.Path]::GetTempPath()) 'KxCraft-RemoteVerify')
        }
    }
    $siteRoot = Split-Path -Parent (Split-Path -Parent ([IO.Path]::GetFullPath($Candidate.packRoot)))
    $manifestPath = Join-Path $siteRoot 'updater\manifest.json'
    $remoteUpdater = Get-KxVerifiedRemoteUpdaterManifest
    $localManifest = Read-KxJson $manifestPath
    if ($remoteUpdater.sha256 -cne (Get-KxSha256 $manifestPath) -or [int]$remoteUpdater.sequence -ne [int]$localManifest.sequence -or [string]$remoteUpdater.channelName -cne 'KxCraft' -or [string]$remoteUpdater.channel.packVersion -cne [string]$Candidate.version -or [string]$remoteUpdater.channel.packTomlSha256 -cne [string]$releaseRemote.packTomlSha256 -or [int]$remoteUpdater.channel.modCount -ne [int]$releaseRemote.modCount) { throw 'El manifiesto RSA público no coincide con la versión, hash y conteo del Packwiz recién publicado.' }
    $retiredRoutes = @(('managed-' + '3players'), ('private-' + '3players'))
    foreach ($retired in $retiredRoutes) { Assert-KxRemote404 ('https://francho2002.github.io/kxcraft/pack/' + $retired + '/pack.toml') }
    $htmlTemp = Join-Path ([IO.Path]::GetTempPath()) ('kx-index-' + [Guid]::NewGuid().ToString('N') + '.html')
    try {
        $null = Invoke-KxWebRequestWithRetry 'https://francho2002.github.io/kxcraft/index.html' $htmlTemp 45 $headers
        $html = [IO.File]::ReadAllText($htmlTemp)
        $pagePackage = [pscustomobject]@{ url='https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip'; sha256=[string]$releaseRemote.packageSha256 }
        Assert-KxPublicPackagePinHtml $html $pagePackage $packageVersion 'HTML público'
    }
    finally { if (Test-Path -LiteralPath $htmlTemp) { Remove-Item -LiteralPath $htmlTemp -Force } }
    $packageTemp = Join-Path ([IO.Path]::GetTempPath()) ('kx-release-package-' + [Guid]::NewGuid().ToString('N') + '.zip')
    try {
        $null = Invoke-KxWebRequestWithRetry ([string]$releaseRemote.packageUrl) $packageTemp 180 $headers
        $packageLength = [long](Get-Item -LiteralPath $packageTemp).Length
        $packageHash = Get-KxSha256 $packageTemp
        if ($packageLength -ne [long]$releaseRemote.packageLength -or $packageHash -cne [string]$releaseRemote.packageSha256) { throw "El asset versionado KxCraft.zip remoto no coincide: bytes=$packageLength SHA-256=$packageHash." }
    }
    finally { if (Test-Path -LiteralPath $packageTemp) { Remove-Item -LiteralPath $packageTemp -Force } }
    return [pscustomobject]@{ release = $releaseRemote; indexEntries = $entries.Count; changedJarsVerified = $Candidate.changes.added.Count + $Candidate.changes.updated.Count; updaterManifestVerified=$true; retiredChannels404=$true; packageLength=$packageLength; packageSha256=$packageHash }
}

function Set-KxPublicPackageMetadata([string]$HtmlPath, $Package, [string]$Version) {
    if (!(Test-Path -LiteralPath $HtmlPath -PathType Leaf)) { throw "No existe la página para fijar el paquete: $HtmlPath" }
    $html = [IO.File]::ReadAllText($HtmlPath)
    $panelPattern = '(?is)<article\b(?=[^>]*\bkx-play-panel--pack\b)[^>]*>.*?</article>'
    $panels = [regex]::Matches($html,$panelPattern)
    if ($panels.Count -ne 1) { throw "La página debe contener una sola tarjeta de descarga de KxCraft: $HtmlPath" }
    $panel = $panels[0].Value
    $urlPattern = 'href="https://github\.com/Francho2002/kxcraft/releases/(?:latest/download|download/kxc-[A-Za-z0-9.-]+)/KxCraft\.zip"'
    $importSpanPattern = '(?is)(<span\b(?=[^>]*\bid="kxcraft-import-url")[^>]*>).*?(</span>)'
    $anchors = [regex]::Matches($panel,$urlPattern)
    $importSpans = [regex]::Matches($panel,$importSpanPattern)
    if ($anchors.Count -eq 1 -and $importSpans.Count -eq 0) {
        $panel = [regex]::Replace($panel,$urlPattern,('href="' + [string]$Package.url + '"'))
    }
    elseif ($anchors.Count -eq 0 -and $importSpans.Count -eq 1) {
        $panel = [regex]::Replace($panel,$importSpanPattern,[System.Text.RegularExpressions.MatchEvaluator]{ param($m) $m.Groups[1].Value + [string]$Package.url + $m.Groups[2].Value })
    }
    else { throw "La tarjeta debe contener un solo enlace o control de copia reconocido a KxCraft.zip: $HtmlPath" }
    $hashPattern = '(?i)(SHA-256\s*<code\b[^>]*>)[0-9a-f]{64}(</code>)'
    if ([regex]::Matches($panel,$hashPattern).Count -ne 1) { throw "La tarjeta debe contener un único SHA-256 de KxCraft.zip: $HtmlPath" }
    $panel = [regex]::Replace($panel,$hashPattern,[System.Text.RegularExpressions.MatchEvaluator]{param($m) $m.Groups[1].Value + [string]$Package.sha256 + $m.Groups[2].Value})
    $versionSpanPattern = '(?is)(<p>\s*Versi[oó]n\s+<span\b(?=[^>]*\bdata-kx-package-version\b)[^>]*>)[0-9]+\.[0-9]+\.[0-9]+(</span>\s*</p>)'
    $plainVersionPattern = '(?i)(<p>\s*Versi[oó]n\s+)[0-9]+\.[0-9]+\.[0-9]+(\s*</p>)'
    if ([regex]::Matches($panel,$versionSpanPattern).Count -eq 1) {
        $panel = [regex]::Replace($panel,$versionSpanPattern,[System.Text.RegularExpressions.MatchEvaluator]{param($m) $m.Groups[1].Value + $Version + $m.Groups[2].Value})
    }
    elseif ([regex]::Matches($panel,$plainVersionPattern).Count -eq 1) {
        $panel = [regex]::Replace($panel,$plainVersionPattern,[System.Text.RegularExpressions.MatchEvaluator]{param($m) $m.Groups[1].Value + $Version + $m.Groups[2].Value})
    }
    else { throw "La tarjeta debe contener una única versión visible de KxCraft: $HtmlPath" }
    $html = $html.Substring(0,$panels[0].Index) + $panel + $html.Substring($panels[0].Index + $panels[0].Length)
    [IO.File]::WriteAllText($HtmlPath,$html,(New-Object Text.UTF8Encoding($false)))
}

function Assert-KxPublicPackagePinHtml([string]$Html, $Package, [string]$Version, [string]$Label) {
    $panelPattern = '(?is)<article\b(?=[^>]*\bkx-play-panel--pack\b)[^>]*>.*?</article>'
    $panels = [regex]::Matches($Html,$panelPattern)
    if ($panels.Count -ne 1) { throw "$Label no contiene una única tarjeta de descarga KxCraft." }
    $panel = $panels[0].Value
    $expectedPackageReference = [regex]::Escape([string]$Package.url)
    $expectedHash = '(?i)SHA-256\s*<code\b[^>]*>' + [regex]::Escape([string]$Package.sha256) + '</code>'
    $expectedVersionPlain = '(?i)<p>\s*Versi[oó]n\s+' + [regex]::Escape($Version) + '\s*</p>'
    $expectedVersionSpan = '(?is)<p>\s*Versi[oó]n\s+<span\b(?=[^>]*\bdata-kx-package-version\b)[^>]*>' + [regex]::Escape($Version) + '</span>\s*</p>'
    if ([regex]::Matches($panel,$expectedPackageReference).Count -ne 1 -or
        [regex]::Matches($panel,$expectedHash).Count -ne 1 -or
        ([regex]::Matches($panel,$expectedVersionPlain).Count + [regex]::Matches($panel,$expectedVersionSpan).Count) -ne 1) {
        throw "$Label no enlaza el ZIP versionado del baseline con su SHA-256 y versión exactos."
    }
}

function New-KxBaselineTransitionValidator([string]$ValidatorText, $Package) {
    if ([string]$Package.url -notmatch '^https://github\.com/Francho2002/kxcraft/releases/download/kxc-\d+\.\d+\.\d+(?:-final)?/KxCraft\.zip$' -or [string]$Package.sha256 -notmatch '^[0-9a-f]{64}$') {
        throw 'El validador puente requiere el URL versionado y SHA-256 exactos del ZIP baseline.'
    }
    $latestImportAssignment = '$importUrl = ''https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip'''
    $baselineImportAssignment = "`$importUrl = '$([string]$Package.url)'"
    $assignmentCount = [regex]::Matches($ValidatorText,[regex]::Escape($latestImportAssignment)).Count
    if ($assignmentCount -eq 1) {
        $updated = $ValidatorText.Replace($latestImportAssignment,$baselineImportAssignment)
        $updated = $updated.Replace('The package panel must expose the exact latest ZIP import URL and one copy button, without a manual ZIP download link.','The package panel must expose the exact pinned ZIP import URL and one copy button, without a manual ZIP download link.')
        return $updated
    }
    if ($assignmentCount -gt 1) { throw 'El validador contiene más de una asignación del URL de importación latest.' }
    if ($ValidatorText.Contains($baselineImportAssignment)) { return $ValidatorText }
    $oldGate = 'Assert ($html.Contains(''href="https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip"'')) ''The public site must link to the single KxCraft.zip release asset.'''
    $replacement = @'
$baselinePackagePanels = [regex]::Matches($html,'(?is)<article\b(?=[^>]*\bkx-play-panel--pack\b)[^>]*>.*?</article>')
Assert ($baselinePackagePanels.Count -eq 1) 'The public page must contain exactly one KxCraft package panel.'
$baselinePackagePanel = $baselinePackagePanels[0].Value
Assert ([regex]::Matches($baselinePackagePanel,[regex]::Escape('@@BASELINE_URL@@')).Count -eq 1) 'The KxCraft package link must match the immutable baseline URL.'
Assert ([regex]::Matches($baselinePackagePanel,'(?i)SHA-256\s*<code\b[^>]*>@@BASELINE_SHA256@@</code>').Count -eq 1) 'The KxCraft package hash must match the immutable baseline SHA-256.'
'@
    $replacement = $replacement.Replace('@@BASELINE_URL@@',[string]$Package.url).Replace('@@BASELINE_SHA256@@',[string]$Package.sha256)
    $oldGateCount = [regex]::Matches($ValidatorText,[regex]::Escape($oldGate)).Count
    if ($oldGateCount -eq 0) {
        if ($ValidatorText.Contains($replacement.TrimEnd([char]13,[char]10))) { return $ValidatorText }
        throw 'El validador remoto no contiene el gate de importación ni el pin exacto del ZIP baseline actual.'
    }
    if ($oldGateCount -ne 1) { throw 'El validador remoto baseline contiene más de un gate latest; se bloquea el commit puente.' }
    return $ValidatorText.Replace($oldGate,$replacement.TrimEnd([char]13,[char]10))
}

function Publish-KxBaselineDownloadPagePin($Baseline) {
    $package = $Baseline.package
    if ($null -eq $package -or [string]$package.fileName -cne 'KxCraft.zip' -or
        [string]$package.url -notmatch '^https://github\.com/Francho2002/kxcraft/releases/download/kxc-\d+\.\d+\.\d+(?:-final)?/KxCraft\.zip$' -or
        [string]$package.sha256 -notmatch '^[0-9a-f]{64}$' -or [long]$package.length -le 0) {
        throw 'No se puede fijar la página previa al corte: el ZIP baseline no usa una URL versionada y un SHA-256 válidos.'
    }

    $head = Get-KxRemoteHead
    $stagingRoot = Join-Path ([IO.Path]::GetTempPath()) ('kx-baseline-page-pin-' + [Guid]::NewGuid().ToString('N'))
    [IO.Directory]::CreateDirectory($stagingRoot) | Out-Null
        $fileMap = New-Object System.Collections.Generic.List[object]
    try {
        foreach ($repoPath in @('site/index.html','web/public/index.html')) {
            $remote = Get-KxRemoteRepoFile $repoPath $head
            if ($null -eq $remote -and $repoPath -ceq 'site/index.html') {
                throw "No se pudo obtener $repoPath desde el commit actual para preparar el corte seguro."
            }
            if ($null -eq $remote) { continue }
            if ([string]$remote.encoding -cne 'base64' -or [string]::IsNullOrWhiteSpace([string]$remote.content)) { throw "El archivo remoto $repoPath existe pero su contenido no se pudo decodificar con seguridad." }
            $content = [Convert]::FromBase64String(([string]$remote.content -replace '\s',''))
            $text = [Text.UTF8Encoding]::new($false,$true).GetString($content)
            $localPath = Join-Path $stagingRoot ($repoPath.Replace('/','_'))
            [IO.File]::WriteAllText($localPath,$text,(New-Object Text.UTF8Encoding($false)))
            Set-KxPublicPackageMetadata $localPath $package ([string]$Baseline.version)
            $updated = [IO.File]::ReadAllText($localPath)
            Assert-KxPublicPackagePinHtml $updated $package ([string]$Baseline.version) $repoPath
            if ($text -cne $updated) { $fileMap.Add([pscustomobject]@{ localPath=$localPath; repositoryPath=$repoPath; binary=$false }) }
        }

        $remoteValidator = Get-KxRemoteRepoFile '.github/scripts/Validate-GitHubPagesPackwizSnapshot.ps1' $head
        if ($null -eq $remoteValidator -or [string]$remoteValidator.encoding -cne 'base64' -or [string]::IsNullOrWhiteSpace([string]$remoteValidator.content)) {
            throw 'No se pudo obtener el validador de Pages vigente desde el mismo HEAD para preparar el puente.'
        }
        $validatorBytes = [Convert]::FromBase64String(([string]$remoteValidator.content -replace '\s',''))
        $validatorText = [Text.UTF8Encoding]::new($false,$true).GetString($validatorBytes)
        $transitionalValidator = New-KxBaselineTransitionValidator $validatorText $package
        $validatorPath = Join-Path $stagingRoot 'Validate-GitHubPagesPackwizSnapshot.ps1'
        [IO.File]::WriteAllText($validatorPath,$transitionalValidator,(New-Object Text.UTF8Encoding($false)))
        if ($validatorText -cne $transitionalValidator) { $fileMap.Add([pscustomobject]@{ localPath=$validatorPath; repositoryPath='.github/scripts/Validate-GitHubPagesPackwizSnapshot.ps1'; binary=$false }) }

        $live = Get-KxRemoteTextSnapshot 'https://francho2002.github.io/kxcraft/index.html' 1048576
        $liveAlreadyPinned = $true
        try { Assert-KxPublicPackagePinHtml $live.text $package ([string]$Baseline.version) 'La página pública actual' }
        catch { $liveAlreadyPinned = $false }
        if (!$liveAlreadyPinned -or $fileMap.Count -gt 0) {
            if ($fileMap.Count -eq 0) { throw 'La página servida parece fijada pero el contenido de origen aún no prueba el pin inmutable del baseline.' }
            $commit = New-KxRemoteCommit 'KxCraft pin baseline download before channel cutover' @($fileMap.ToArray()) $head
            $null = Wait-KxPagesDeployment $commit ([int]$script:KxConfig.github.pagesTimeoutSeconds)
            $live = Get-KxRemoteTextSnapshot 'https://francho2002.github.io/kxcraft/index.html' 1048576
            Assert-KxPublicPackagePinHtml $live.text $package ([string]$Baseline.version) 'La página pública después del pin baseline'
            return [pscustomobject]@{ commit=$commit; changed=$true; packageUrl=[string]$package.url; packageSha256=[string]$package.sha256 }
        }
        return [pscustomobject]@{ commit=$null; changed=$false; packageUrl=[string]$package.url; packageSha256=[string]$package.sha256 }
    }
    finally {
        if (Test-Path -LiteralPath $stagingRoot) { Remove-Item -LiteralPath $stagingRoot -Recurse -Force -ErrorAction SilentlyContinue }
    }
}

function Set-KxSignedUpdaterPin([string]$SiteRoot, [string]$PackRoot, [string]$BundlePath, [int]$ExpectedPublishedSequence = -1, [switch]$ForceSequenceAdvance) {
    $candidateRoot = [IO.Path]::GetFullPath((Split-Path -Parent $SiteRoot))
    $manifestPath = Join-Path $SiteRoot 'updater\manifest.json'
    $signaturePath = Join-Path $SiteRoot 'updater\manifest.sig'
    $manifest = Read-KxJson $manifestPath
    $sequence = 0
    if (![int]::TryParse([string]$manifest.sequence,[ref]$sequence) -or $sequence -lt 1) { throw 'La secuencia firmada previa no es válida; no se puede preparar una actualización monotónica.' }
    $remoteUpdater = Get-KxVerifiedRemoteUpdaterManifest
    if ($ForceSequenceAdvance) {
        $manifest.sequence = Get-KxNextUpdaterSequence $sequence ([int]$remoteUpdater.sequence) -ForceAdvance
    }
    else {
        if ($ExpectedPublishedSequence -lt 1 -or [int]$remoteUpdater.sequence -ne $ExpectedPublishedSequence) { throw 'La secuencia firmada remota cambió después de la revisión; no se firma esta publicación.' }
        $manifest.sequence = Get-KxNextUpdaterSequence $sequence ([int]$remoteUpdater.sequence)
    }
    $gate = Read-KxJson (Join-Path $PackRoot 'release.json')
    if ([string]$gate.state -cne 'PUBLISHED' -or [string]$gate.packTomlUrl -cne $script:KxPackTomlUrl -or [string]$gate.packTomlSha256 -cne (Get-KxSha256 (Join-Path $PackRoot 'pack.toml'))) { throw 'No se firma un pin de Packwiz que no esté publicado y verificado localmente.' }
    $manifest.state = 'PUBLISHED'
    $manifest.channels = [ordered]@{
        KxCraft = [ordered]@{
            packVersion = [string]$gate.releaseVersion
            packTomlUrl = $script:KxPackTomlUrl
            packTomlSha256 = [string]$gate.packTomlSha256
            modCount = [int]$gate.modCount
        }
    }
    Write-KxJsonAtomic $manifestPath $manifest
    $bundleVersion = [string]$manifest.updaterVersion
    if ($bundleVersion -notmatch '^\d+\.\d+\.\d+$') { throw 'La versión del Updater del manifiesto no es válida.' }
    if ([string]::IsNullOrWhiteSpace($BundlePath)) { throw 'El firmador requiere una ruta explícita al bundle Updater aprobado.' }
    $expectedBundlePath = Join-Path $candidateRoot ('binaries\distribution-v1\updater\releases\' + $bundleVersion + '\KxCraft-Updater.zip')
    $bundlePath = [IO.Path]::GetFullPath($BundlePath)
    if ($bundlePath -cne [IO.Path]::GetFullPath($expectedBundlePath)) { throw 'El bundle pasado al firmador no es el artefacto aprobado dentro del candidato activo.' }
    $signer = Join-Path $script:KxRoot 'tools\distribution\updater\Sign-KxCraftUpdaterPublishedManifest.ps1'
    if (!(Test-Path -LiteralPath $signer -PathType Leaf)) { throw 'Falta el firmador oficial del manifiesto RSA.' }
    $updaterPath = Join-Path $script:KxRoot 'tools\distribution\updater\KxCraft-Updater.ps1'
    $managedFilesPath = Join-Path $script:KxRoot 'tools\packwiz\KxCraft-ManagedFiles.ps1'
    foreach ($required in @($bundlePath,$updaterPath,$managedFilesPath)) { if (!(Test-Path -LiteralPath $required -PathType Leaf)) { throw "Pinned Updater bundle/source/helper is incomplete: $required" } }
    & $signer -CandidateRoot $candidateRoot -ManifestPath $manifestPath -SignaturePath $signaturePath -PackRoot $PackRoot -BundlePath $bundlePath -UpdaterPath $updaterPath -ManagedFilesPath $managedFilesPath
    return (Read-KxJson $manifestPath)
}

function New-KxForwardRollback([string]$CandidateSiteRoot, $Baseline, [int]$TimeoutSeconds, $CompatiblePackage = $null) {
    $rollbackRoot = Join-Path (Split-Path -Parent $CandidateSiteRoot) ('rollback-site-' + [DateTime]::UtcNow.ToString('yyyyMMddTHHmmssfffZ'))
    $candidateRoot = [IO.Path]::GetFullPath((Split-Path -Parent $CandidateSiteRoot))
    $rollbackRoot = [IO.Path]::GetFullPath($rollbackRoot)
    $candidatePrefix = $candidateRoot.TrimEnd('\') + '\'
    if (!$rollbackRoot.StartsWith($candidatePrefix,[StringComparison]::OrdinalIgnoreCase)) { throw 'La ruta temporal de rollback sale del candidato actual.' }
    [IO.Directory]::CreateDirectory($rollbackRoot) | Out-Null
    $baselineSiteRoot = [IO.Path]::GetFullPath([string]$Baseline.siteRoot)
    foreach ($item in (Get-ChildItem -LiteralPath $baselineSiteRoot -Force)) {
        if ($item.Name -ceq 'pack') { continue }
        Copy-Item -LiteralPath $item.FullName -Destination $rollbackRoot -Recurse
    }
    $candidateManifestPath = Join-Path $CandidateSiteRoot 'updater\manifest.json'
    $rollbackManifestPath = Join-Path $rollbackRoot 'updater\manifest.json'
    $candidateManifest = Read-KxJson $candidateManifestPath
    $candidateSequence = 0
    if ($candidateManifest.state -cne 'PUBLISHED' -or ![int]::TryParse([string]$candidateManifest.sequence,[ref]$candidateSequence) -or $candidateSequence -lt 1 -or [string]$candidateManifest.updaterVersion -notmatch '^\d+\.\d+\.\d+$') {
        throw 'El manifiesto candidato no contiene estado, secuencia y versión Updater válidos para el rollback.'
    }
    $candidateChannels = @($candidateManifest.channels.PSObject.Properties | Where-Object { $_.MemberType -eq 'NoteProperty' })
    if ($candidateChannels.Count -ne 1 -or $candidateChannels[0].Name -cne 'KxCraft') { throw 'El rollback requiere el manifiesto candidato del único canal KxCraft.' }
    $candidateUpdaterVersion = [string]$candidateManifest.updaterVersion
    $candidateBundle = Join-Path (Split-Path -Parent $CandidateSiteRoot) ('binaries\distribution-v1\updater\releases\' + $candidateUpdaterVersion + '\KxCraft-Updater.zip')
    if (!(Test-Path -LiteralPath $candidateBundle -PathType Leaf) -or [long](Get-Item -LiteralPath $candidateBundle).Length -ne [long]$candidateManifest.bundle.length -or (Get-KxSha256 $candidateBundle) -cne [string]$candidateManifest.bundle.sha256) {
        throw 'El bundle Updater del manifiesto candidato no coincide con los bytes disponibles para el rollback.'
    }
    Copy-Item -LiteralPath $candidateManifestPath -Destination $rollbackManifestPath -Force
    $rollbackPack = Join-Path $rollbackRoot 'pack\KxCraft'
    [IO.Directory]::CreateDirectory((Split-Path -Parent $rollbackPack)) | Out-Null
    Copy-Item -LiteralPath $Baseline.packRoot -Destination $rollbackPack -Recurse

    $packPath = Join-Path $rollbackPack 'pack.toml'
    $indexPath = Join-Path $rollbackPack 'index.toml'
    $packText = [IO.File]::ReadAllText($packPath)
    $packText = [regex]::Replace($packText,'(?m)^name\s*=\s*"[^"]*"\s*$','name = "KxCraft"')
    $packText = [regex]::Replace($packText,'(?m)^version\s*=\s*"[^"]*"\s*$',('version = ' + (ConvertTo-KxTomlString ([string]$Baseline.version))))
    $packText = [regex]::Replace($packText,'(?m)^hash\s*=\s*"[0-9a-f]+"\s*$',('hash = ' + (ConvertTo-KxTomlString (Get-KxSha256 $indexPath))))
    [IO.File]::WriteAllText($packPath,$packText,(New-Object Text.UTF8Encoding($false)))
    $release = Read-KxJson (Join-Path $rollbackPack 'release.json')
    $release.state = 'PUBLISHED'
    $release.releaseVersion = [string]$Baseline.version
    $release.packTomlUrl = $script:KxPackTomlUrl
    $release.packTomlSha256 = Get-KxSha256 $packPath
    $release.modCount = @($Baseline.mods).Count
    $release.indexEntryCount = @($Baseline.indexRecords).Count
    $package = if ($null -ne $CompatiblePackage) { $CompatiblePackage } else { $Baseline.package }
    if ($null -eq $package -or [string]$package.fileName -cne 'KxCraft.zip' -or [string]$package.sha256 -notmatch '^[0-9a-f]{64}$' -or [long]$package.length -le 0 -or [string]$package.url -notmatch '^https://github\.com/Francho2002/kxcraft/releases/download/kxc-') { throw 'No existe un pin inmutable verificado para restaurar el ZIP del baseline.' }
    if ($CompatiblePackage) {
        if (!$package.path -or !(Test-Path -LiteralPath ([string]$package.path) -PathType Leaf) -or [long](Get-Item -LiteralPath ([string]$package.path)).Length -ne [long]$package.length -or (Get-KxSha256 ([string]$package.path)) -cne [string]$package.sha256) { throw 'El paquete de rollback compatible no coincide con el hash local verificado.' }
    }
    $release | Add-Member -NotePropertyName packageFileName -NotePropertyValue 'KxCraft.zip' -Force
    $packageVersionMatch = [regex]::Match([string]$package.url,'^https://github\.com/Francho2002/kxcraft/releases/download/kxc-(\d+\.\d+\.\d+)(?:-final)?/KxCraft\.zip$')
    if (!$packageVersionMatch.Success) { throw 'No se pudo obtener la versión inmutable del ZIP compatible de rollback.' }
    $release | Add-Member -NotePropertyName packageVersion -NotePropertyValue $packageVersionMatch.Groups[1].Value -Force
    $release | Add-Member -NotePropertyName packageLength -NotePropertyValue ([long]$package.length) -Force
    $release | Add-Member -NotePropertyName packageSha256 -NotePropertyValue ([string]$package.sha256) -Force
    $release | Add-Member -NotePropertyName packageUrl -NotePropertyValue ([string]$package.url) -Force
    Write-KxJsonAtomic (Join-Path $rollbackPack 'release.json') $release
    $rollbackPagePackage = [pscustomobject]@{ url='https://github.com/Francho2002/kxcraft/releases/latest/download/KxCraft.zip'; sha256=[string]$package.sha256 }
    Set-KxPublicPackageMetadata (Join-Path $rollbackRoot 'index.html') $rollbackPagePackage $packageVersionMatch.Groups[1].Value

    $null = Set-KxSignedUpdaterPin -SiteRoot $rollbackRoot -PackRoot $rollbackPack -BundlePath $candidateBundle -ForceSequenceAdvance
    $validator = Join-Path $script:KxRoot '.github\scripts\Validate-GitHubPagesPackwizSnapshot.ps1'
    & $validator -SiteRoot $rollbackRoot -PublicSourceHtmlPath (Join-Path $rollbackRoot 'index.html')
    $rollbackCandidate = [pscustomobject]@{
        version = [string]$Baseline.version
        packRoot = $rollbackPack
        package = $package
        sources = @{}
        changes = [pscustomobject]@{ added=@(); updated=@(); removed=@() }
        profileRecords = @($Baseline.mods)
    }
    $rollbackFiles = @(
        [pscustomobject]@{ localPath=(Join-Path $rollbackRoot 'index.html'); repositoryPath='site/index.html'; binary=$false },
        [pscustomobject]@{ localPath=(Join-Path $rollbackRoot 'updater\manifest.json'); repositoryPath='site/updater/manifest.json'; binary=$false },
        [pscustomobject]@{ localPath=(Join-Path $rollbackRoot 'updater\manifest.sig'); repositoryPath='site/updater/manifest.sig'; binary=$false }
    )
    $rollbackControls = @(Get-KxPagesReleaseControlFiles | Where-Object { [string]$_.repositoryPath -cne 'web/public/index.html' })
    $rollbackControls += [pscustomobject]@{ localPath=(Join-Path $rollbackRoot 'index.html'); repositoryPath='web/public/index.html'; binary=$false }
    $rollbackFiles += @($rollbackControls)
    $commit = Publish-KxPackSnapshot $rollbackPack 'KxCraft forward-sequence rollback on permanent channel' $rollbackFiles
    $null = Wait-KxPagesDeployment $commit $TimeoutSeconds
    $null = Verify-KxRemoteSnapshot $rollbackCandidate $commit $false
    return $commit
}

function Invoke-KxPublicationSequence([scriptblock]$PublishAssets, [scriptblock]$VerifyAssets, [scriptblock]$PublishManifest, [scriptblock]$WaitAndVerify, [scriptblock]$RollbackManifest) {
    $assets = & $PublishAssets
    if ($null -ne $assets) { $null = & $VerifyAssets $assets }
    $manifest = & $PublishManifest $assets
    $manifestPublished = $true
    # Verification helpers may return diagnostic objects/URLs. Keep them out of
    # this function's success value so callers always receive one sequence object.
    try { $null = & $WaitAndVerify $manifest }
    catch {
        $original = $_
        if ($manifestPublished) {
            try { $null = & $RollbackManifest $manifest }
            catch { throw "Falló el despliegue y también falló el rollback del manifest; intervención urgente. Error despliegue: $($original.Exception.Message); rollback: $($_.Exception.Message)" }
        }
        throw $original
    }
    return [pscustomobject]@{ assets = $assets; manifest = $manifest }
}

function Invoke-KxPublishUpdate {
    $activePath = Join-Path (Split-Path -Parent $script:Paths.candidateRoot) 'active-candidate.json'
    if (!(Test-Path -LiteralPath $activePath -PathType Leaf)) { throw 'No hay candidato preparado. Usá primero «Preparar actualización».' }
    $active = Read-KxJson $activePath
    $candidateRoot = [IO.Path]::GetFullPath([string]$active.candidate)
    $candidatePrefix = [IO.Path]::GetFullPath($script:Paths.candidateRoot).TrimEnd('\') + '\'
    if (!$candidateRoot.StartsWith($candidatePrefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'La ruta del candidato sale del directorio privado permitido.' }
    $review = Read-KxJson (Join-Path $candidateRoot 'candidate.json')
    if ($review.status -ceq 'BLOCKED') { throw 'El candidato tiene bloqueos de fuentes; resolver exactamente esos archivos y volver a prepararlo.' }
    $baseline = Get-KxBaseline
    if ($baseline.version -cne [string]$review.baselineVersion) { throw 'El canal cambió desde la preparación. Revisá y prepará nuevamente.' }
    $remoteUpdater = Get-KxVerifiedRemoteUpdaterManifest
    $migration = Get-KxChannelMigrationDecision $remoteUpdater $baseline
    if ([bool]$review.channelMigration -ne [bool]$migration.required) { throw 'El estado de migración del canal cambió desde la preparación. Revisá y prepará nuevamente.' }
    if ($null -ne $review.PSObject.Properties['signedSequenceBaseline'] -and [int]$review.signedSequenceBaseline -ne [int]$remoteUpdater.sequence) { throw 'La secuencia firmada remota cambió desde la preparación. Revisá y prepará nuevamente.' }
    $profile = Get-KxProfileSnapshot $script:Paths.clientMods $script:Paths.exclusions
    $candidateHashMap = @{}; foreach ($row in $review.profileRecords) { $candidateHashMap[[string]$row.filename] = [string]$row.sha256 }
    if ($candidateHashMap.Count -ne $profile.records.Count) { throw 'El perfil cambió desde la preparación. Revisá y prepará nuevamente.' }
    foreach ($row in $profile.records) { if (!$candidateHashMap.ContainsKey($row.filename) -or $candidateHashMap[$row.filename] -cne $row.sha256) { throw "Cambió el perfil desde la preparación: $($row.filename)." } }
    $candidatePackage = Assert-KxCandidatePackage $review
    if ($null -eq $baseline.package) { throw 'El baseline no tiene un ZIP publicado y verificado para rollback.' }
    $releaseControlFiles = @(Get-KxPagesReleaseControlFiles)
    $hasUploads = [int]$review.uploadCount -gt 0
    $checked = $null
    if (!$hasUploads) {
        $checked = Assert-KxCandidateForSigning $review.siteRoot ([string]$review.version) $profile.records.Count
        $summaryEntryCount = $checked.entries.Count
    }
    else {
        $checked = [pscustomobject]@{ release = [pscustomobject]@{ modCount = $profile.records.Count } }
        $summaryEntryCount = $baseline.indexRecords.Count - $baseline.mods.Count + $profile.records.Count
    }
    $summary = "Versión $($review.version); mods=$($checked.release.modCount); entradas=$summaryEntryCount; cambios: +$($review.changes.added.Count), actualizados $($review.changes.updated.Count), -$($review.changes.removed.Count); uploads autorizados=$($review.uploadCount); excluidos server-only=$($review.excluded.Count)."
    Write-Host "`nRESUMEN FINAL`n$summary" -ForegroundColor Yellow
    $confirm = Read-Host ("Para publicar escribí exactamente PUBLICAR {0}" -f $review.version)
    if ($confirm -cne ("PUBLICAR {0}" -f $review.version)) { Write-Host 'Publicación cancelada; el canal permanece igual.'; return }

    $repo = '{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository
    $latestBefore = Invoke-KxGhApi 'GET' ("repos/{0}/releases/latest" -f $repo)
    if ([string]$latestBefore.tag_name -cne [string]$baseline.package.tag) { throw 'La release latest cambió desde que se fijó el baseline; no se firma ni publica.' }
    $baselineLatestProof = Verify-KxLatestReleasePackage ([string]$baseline.package.sha256) ([long]$baseline.package.length)
    $candidatePackageProof = Confirm-KxReleasePackage $candidatePackage $true

    $assetCommit = $null
    if ($hasUploads) {
        $uploads = @($review.sources.PSObject.Properties | Where-Object { $_.Value.uploadPending })
        if ($uploads.Count -eq 0) { throw 'uploadCount no coincide con los registros del candidato.' }
        $binaryMap = foreach ($property in $uploads) {
            $source = $property.Value
            $record = @($review.profileRecords | Where-Object { $_.filename -ceq $property.Name }) | Select-Object -First 1
            if ($null -eq $record -or !(Test-KxDownloadedHash $source.stagedPath $record.sha256)) { throw "El binario autorizado cambió antes de publicar: $($property.Name)" }
            [pscustomobject]@{ localPath = [string]$source.stagedPath; repositoryPath = ('binaries/mods/' + $record.filename); binary = $true }
        }
        $assetCommit = New-KxRemoteCommit ("KxCraft authorized binary assets for {0}" -f $review.version) @($binaryMap)
        foreach ($property in $uploads) {
            $record = @($review.profileRecords | Where-Object { $_.filename -ceq $property.Name }) | Select-Object -First 1
            $url = 'https://raw.githubusercontent.com/{0}/{1}/{2}/binaries/mods/{3}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository, $assetCommit, $record.filename
            $length = Confirm-KxRemoteSource $url $record.sha256 (Join-Path ([IO.Path]::GetTempPath()) 'KxCraft-BinaryUploadVerify')
            if ($length -ne [long]$record.bytes) { throw "Tamaño remoto distinto tras publicar $($record.filename). Manifiesto sin cambios; binario huérfano retenido en GitHub." }
            $property.Value.url = $url; $property.Value.provider = 'GitHub'; $property.Value.verified = $true; $property.Value.uploadPending = $false; $property.Value.bytes = [long]$record.bytes
            $property.Value.sourceEvidence = "Binario propio/exactamente autorizado publicado en commit $assetCommit y descargado de vuelta con SHA-256 completo coincidente."
        }
        $profileForBuild = [pscustomobject]@{ records = @($review.profileRecords); excluded = @($review.excluded); profilePath = [string]$review.profilePath }
        $preparedForBuild = [pscustomobject]@{ changes = $review.changes; sources = $review.sources; binaryStage = Join-Path $candidateRoot 'binary-assets' }
        $candidateBuilt = New-KxPackCandidate $baseline $profileForBuild $preparedForBuild $candidateRoot $review.version
        $review.siteRoot = $candidateBuilt.siteRoot
        $review.uploadCount = 0
        Write-KxJsonAtomic (Join-Path $candidateRoot 'candidate.json') $review
    }
    $packRoot = Join-Path $review.siteRoot 'pack\KxCraft'
    $releasePath = Join-Path $packRoot 'release.json'
    $release = Read-KxJson $releasePath
    if ($assetCommit) { $release.rawBinaryCommit = $assetCommit }
    if ($release.state -cne 'PUBLISHED') { $release.state = 'PUBLISHED' }
    Write-KxJsonAtomic $releasePath $release
    if ($assetCommit) {
        # Regenerate the source map and pin in release.json after the immutable commit is known.
        $sourceMapPath = Join-Path $candidateRoot 'source-map.json'
        $release.packTomlSha256 = Get-KxSha256 (Join-Path $packRoot 'pack.toml')
        $release.sourceMapSha256 = Get-KxSha256 $sourceMapPath
        Write-KxJsonAtomic $releasePath $release
    }
    $null = Assert-KxSnapshot ([pscustomobject]@{ packRoot = $packRoot })
    $updaterManifest = Read-KxJson (Join-Path $review.siteRoot 'updater\manifest.json')
    $updaterVersion = [string]$updaterManifest.updaterVersion
    if ($updaterVersion -notmatch '^\d+\.\d+\.\d+$') { throw 'El manifiesto candidato declara una versión de Updater inválida.' }
    $updaterBundlePath = Join-Path $candidateRoot ('binaries\distribution-v1\updater\releases\' + $updaterVersion + '\KxCraft-Updater.zip')
    if (!(Test-Path -LiteralPath $updaterBundlePath -PathType Leaf)) { throw "Falta el bundle Updater verificado para la versión ${updaterVersion}: $updaterBundlePath" }
    $null = Set-KxSignedUpdaterPin -SiteRoot $review.siteRoot -PackRoot $packRoot -BundlePath $updaterBundlePath -ExpectedPublishedSequence ([int]$remoteUpdater.sequence)
    $validation = Join-Path $script:KxRoot '.github\scripts\Validate-GitHubPagesPackwizSnapshot.ps1'
    & $validation -SiteRoot $review.siteRoot
    $remoteCandidate = [pscustomobject]@{ version = $review.version; packRoot = $packRoot; package = $candidatePackage; sources = $review.sources; changes = $review.changes; profileRecords = @($review.profileRecords) }
    $script:currentPublishCandidate = $remoteCandidate
    $publishFiles = @(
        [pscustomobject]@{ localPath = (Join-Path $review.siteRoot 'index.html'); repositoryPath = 'site/index.html'; binary = $false },
        [pscustomobject]@{ localPath = (Join-Path $review.siteRoot 'updater\manifest.json'); repositoryPath = 'site/updater/manifest.json'; binary = $false },
        [pscustomobject]@{ localPath = (Join-Path $review.siteRoot 'updater\manifest.sig'); repositoryPath = 'site/updater/manifest.sig'; binary = $false }
    )
    $publishFiles += @($releaseControlFiles)

    $sequence = Invoke-KxPublicationSequence `
        { return [pscustomobject]@{ binaryCommit=$assetCommit; candidatePackage=$candidatePackageProof; baselinePackage=$baselineLatestProof } } `
        { param($assets)
            if ($null -eq $assets -or !$assets.candidatePackage.verified -or !$assets.baselinePackage.sha256) { throw 'ZIP candidato o ZIP de rollback no pasó la verificación previa a la firma.' }
            $latestCheck = Invoke-KxGhApi 'GET' ("repos/{0}/releases/latest" -f ('{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository))
            if ([string]$latestCheck.tag_name -cne [string]$baseline.package.tag) { throw 'La release latest dejó de apuntar al baseline antes de publicar Pages.' }
            $candidateRelease = Get-KxReleasePackageRecord ([string]$candidatePackageProof.tag)
            if (![bool]$candidateRelease.release.prerelease -or [long]$candidateRelease.asset.size -ne [long]$candidatePackage.length) { throw 'El asset candidato dejó de estar en prerelease o cambió de tamaño antes de publicar Pages.' }
            $null = Publish-KxBaselineDownloadPagePin $baseline
            $latestCheck = Invoke-KxGhApi 'GET' ("repos/{0}/releases/latest" -f ('{0}/{1}' -f $script:KxConfig.github.owner, $script:KxConfig.github.repository))
            if ([string]$latestCheck.tag_name -cne [string]$baseline.package.tag) { throw 'La release latest cambió durante el pin seguro de la página baseline.' }
            $null = Promote-KxReleasePackageToLatest $candidatePackage ([string]$baseline.package.tag)
            $null = Verify-KxLatestReleasePackage ([string]$candidatePackage.sha256) ([long]$candidatePackage.length)
        } `
        { param($x) Publish-KxPackSnapshot $packRoot ("KxCraft modpack {0}" -f $review.version) $publishFiles } `
        { param($commit)
            $null = Wait-KxPagesDeployment $commit ([int]$script:KxConfig.github.pagesTimeoutSeconds)
            $null = Verify-KxRemoteSnapshot $script:currentPublishCandidate $commit $false
            $null = Verify-KxLatestReleasePackage ([string]$candidatePackage.sha256) ([long]$candidatePackage.length)
        } `
        { param($commit) New-KxForwardRollback $review.siteRoot $baseline ([int]$script:KxConfig.github.pagesTimeoutSeconds) $candidatePackage }
    $newPackRoot = Join-Path $candidateRoot 'site\pack\KxCraft'
    $inventoryOutput = Join-Path $candidateRoot 'published-inventory.json'
    $inventoryFiles = foreach ($row in $profile.records) { [pscustomobject]@{ filename = $row.filename; bytes = $row.bytes; sha256 = $row.sha256; modIds = @($row.modIds); projectName = $row.name; profileModVersion = $row.version; selectedForClient = $true } }
    Write-KxJsonAtomic $inventoryOutput ([pscustomobject]@{ schemaVersion = 1; files = @($inventoryFiles); source = 'profile scan verified at publication'; publishedVersion = $review.version })
    Write-KxJsonAtomic $script:Paths.statePath ([pscustomobject]@{ schemaVersion = 1; releaseVersion = $review.version; publishedPackRoot = $newPackRoot; inventoryPath = $inventoryOutput; lastCommit = $sequence.manifest })
    Write-Host ("Publicado KxCraft {0}; commit {1}. Manifiestos remotos verificados." -f $review.version, $sequence.manifest) -ForegroundColor Green
}

function Start-KxManager {
    $null = Write-KxManagerConfigDefaults
    while ($true) {
        Write-Host "`nKxCraft — administrador de actualizaciones" -ForegroundColor Cyan
        Write-Host '1. Revisar cambios'
        Write-Host '2. Preparar actualización'
        Write-Host '3. Publicar actualización'
        Write-Host '4. Salir'
        $choice = Read-Host 'Elegí una opción'
        try {
            switch ($choice) {
                '1' {
                    $baseline = Get-KxBaseline
                    $profile = Get-KxProfileSnapshot $script:Paths.clientMods $script:Paths.exclusions
                    $changes = Get-KxChangeSet $baseline $profile
                    Write-Host ("Canal publicado: {0}; cliente: {1} JAR; exclusiones server-only: {2}" -f $baseline.version, $profile.records.Count, $profile.excluded.Count)
                    Show-KxChanges $changes
                }
                '2' { Invoke-KxPrepareUpdate }
                '3' { Invoke-KxPublishUpdate }
                '4' { return }
                default { Write-Warning 'Opción inválida.' }
            }
        }
        catch { Write-Host ("ERROR: {0}" -f $_.Exception.Message) -ForegroundColor Red }
    }
}

if (!$LibraryOnly) { Start-KxManager }
