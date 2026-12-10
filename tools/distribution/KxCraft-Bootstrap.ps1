[CmdletBinding()]
param(
    [ValidateSet('KxCraft')]
    [string]$Channel = 'KxCraft'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$script:BootstrapVersion = '1.0.1'
$script:ManifestUrl = 'https://francho2002.github.io/kxcraft/updater/manifest.json'
$script:PackTomlUrl = 'https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml'
$script:MigrationManifestSha256 = '227a68ff1abf61ae628f218a4c3687343035f949c72243fc94102ed57f4bb518'
$script:MigrationOldPackTomlSha256 = 'f03a478f0cb1f978c620194347a726b3683fc33d0af232e2952270d3e90a8463'
$script:MigrationKxCraftPackTomlSha256 = '6ec49aa98abea34141aa154743effd9ffb4df8d7953d4095891c946321adc920'
$script:MigrationSequence = 4
$script:MigrationUpdaterVersion = '1.0.2'
$script:MigrationBundleUrl = 'https://raw.githubusercontent.com/Francho2002/kxcraft/ab6123a2458edb8b94d523b6dab4dd16edca5249/distribution-v1/updater/releases/1.0.2/KxCraft-Updater.zip'
$script:MigrationBundleLength = 9540L
$script:MigrationBundleSha256 = 'de0194d705b110bce20a5f86b04a3395db3897e325192145cefe7fd56dfc8b0b'
$script:MigrationUpdaterFiles = @{
    'KxCraft-Updater.ps1' = [pscustomobject]@{ Length = 26509L; Sha256 = '9d659b76e6ac9ca659da060766df9fa51391bcb5cdc3c02bbaedceddd1ed8b07' }
    'KxCraft-ManagedFiles.ps1' = [pscustomobject]@{ Length = 11056L; Sha256 = 'a8cd2c439a46ba87bb5c05d8378a9f1c6a01b900e0fccd4aaa9de34e1325483d' }
}
$script:TrustedPublicKeyCspBase64 = 'BgIAAACkAABSU0ExAAwAAAEAAQDVrdlpxrI2oXoq+UeXGeQ9a6ZCUBQCzZeUVC+LuuAEWkxhow3Wh2j3ONqSmRjMXEYahLTiarUlusmPKKyxnbieAlxrqb5R6NMNaf+YSVvttw6sTs2o0lFm1Q3oWAwtjfw65vG4QNd/YNmJDTDT2zMS/mnvBArpRz5uR7+fa8b4zeitHOwCatpxDPX1J0lgTJ0ZiLh7ntAlUQc2yvuFvGkO+d4yC0xH1yvdKmszkFKDokAeRWXYOLPL3oQSev1Dkv8jJdDls+21v7NxwJOQMKO0V62V8GMVrGvyYLgp2SWUfDNSjdYRMMHe4DLGtK4ybLmUbOR1IeFN47LtJHsYd7HTYpyAifziHRJuzwbW11lrY7eXs11TTm6UDw86iaY7djcDXb/GSvVYQ+FtKoZMuZikzUgCvOi1+bdPnG6cz2oKen8WL8xiVojAX6tCifGp9RkBjpS2H3rdJdqUFPuwh7AMgfbWmwYMkWmELl8ZZgfeBwEBGQzDp3NQsBz3SimpO7k='
$script:MaximumManifestBytes = 262144
$script:MaximumBundleBytes = 4194304

function Stop-KxBootstrap([string]$Message) {
    [Console]::Error.WriteLine('KxCraft update blocked: ' + $Message)
    exit 12
}

function Get-KxSha256Bytes([byte[]]$Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($Bytes))).Replace('-', '').ToLowerInvariant() }
    finally { $sha.Dispose() }
}

function Assert-KxBootstrapHttps([Uri]$Uri, [string]$Kind) {
    if ($Uri.Scheme -cne 'https' -or !$Uri.IsDefaultPort -or ![string]::IsNullOrEmpty($Uri.UserInfo) -or
        ![string]::IsNullOrEmpty($Uri.Query) -or ![string]::IsNullOrEmpty($Uri.Fragment)) {
        throw ($Kind + ' must be a clean HTTPS URL.')
    }
    if ($Kind -eq 'manifest' -and ($Uri.Host -cne 'francho2002.github.io' -or $Uri.AbsolutePath -cne '/kxcraft/updater/manifest.json')) {
        throw 'Updater manifest origin is not the pinned KxCraft GitHub Pages endpoint.'
    }
    if ($Kind -eq 'signature' -and ($Uri.Host -cne 'francho2002.github.io' -or $Uri.AbsolutePath -cne '/kxcraft/updater/manifest.sig')) {
        throw 'Updater signature origin is not the pinned KxCraft GitHub Pages endpoint.'
    }
    if ($Kind -eq 'bundle' -and ($Uri.Host -cne 'raw.githubusercontent.com' -or
        $Uri.AbsolutePath -notmatch '^/Francho2002/kxcraft/[0-9a-f]{40}/distribution-v1/updater/releases/[0-9]+\.[0-9]+\.[0-9]+/KxCraft-Updater\.zip$')) {
        throw 'Updater bundle must use a full-commit URL in the KxCraft repository.'
    }
}

function Get-KxHttpsBytes([Uri]$Uri, [int]$MaximumBytes, [string]$Kind, [Diagnostics.Stopwatch]$Timer, [switch]$AllowUpdateDownload) {
    $requestTimer = [Diagnostics.Stopwatch]::StartNew()
    Assert-KxBootstrapHttps $Uri $Kind
    $budgetLimit = if ($AllowUpdateDownload) { 15000 } else { 5000 }
    $response = $null
    $stream = $null
    $memory = New-Object IO.MemoryStream
    try {
        $remaining = [int][Math]::Floor(($budgetLimit - $Timer.Elapsed.TotalMilliseconds))
        if ($remaining -le 0) { throw [Net.WebException]::new('Global Bootstrap network budget expired.', [Net.WebExceptionStatus]::Timeout) }
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        $request = [Net.HttpWebRequest]::Create($Uri)
        $request.Method = 'GET'
        $request.AllowAutoRedirect = $false
        $request.Timeout = [Math]::Min($budgetLimit,$remaining)
        $request.ReadWriteTimeout = [Math]::Min($budgetLimit,$remaining)
        $request.UserAgent = 'KxCraft-Bootstrap/' + $script:BootstrapVersion
        $script:BootstrapHttpRequestCount++
        $response = $request.GetResponse()
        if ([int]$response.StatusCode -ne 200) {
            $status = [int]$response.StatusCode
            throw [Net.WebException]::new(($Kind + ' returned HTTP ' + $status + '.'),$null,[Net.WebExceptionStatus]::ProtocolError,$response)
        }
        if ($response.ContentLength -gt $MaximumBytes) { throw ($Kind + ' exceeds the permitted size.') }
        $stream = $response.GetResponseStream()
        $buffer = New-Object byte[] 32768
        while ($true) {
            $remaining = [int][Math]::Floor(($budgetLimit - $Timer.Elapsed.TotalMilliseconds))
            if ($remaining -le 0) { throw [Net.WebException]::new('Global Bootstrap network budget expired while reading a response.', [Net.WebExceptionStatus]::Timeout) }
            # HttpWebRequest.ReadWriteTimeout bounds each underlying read. The response
            # stream setter is unsupported by some .NET 7+ streams.
            $read = $stream.Read($buffer, 0, $buffer.Length)
            if ($read -le 0) { break }
            if (($memory.Length + $read) -gt $MaximumBytes) { throw ($Kind + ' exceeds the permitted size.') }
            $memory.Write($buffer, 0, $read)
            $script:BootstrapHttpBytes += [long]$read
        }
        $result = $memory.ToArray()
        return ,$result
    } catch {
        $cause = $_.Exception
        if (Test-KxBootstrapTransientTransportError $cause) {
            $requestTimer.Stop()
            $wrapped = [InvalidOperationException]::new(("Temporary Bootstrap transport failure: phase={0}; url={1}; durationMs={2}; cause={3}" -f $Kind,$Uri.AbsoluteUri,[Math]::Round($requestTimer.Elapsed.TotalMilliseconds,3),$cause.Message),$cause)
            $wrapped.Data['KxBootstrapTransientTransport'] = $true
            throw $wrapped
        }
        throw
    } finally {
        $requestTimer.Stop()
        $script:BootstrapHttpWaitMilliseconds += $requestTimer.Elapsed.TotalMilliseconds
        if ($stream) { $stream.Dispose() }
        if ($response) { $response.Dispose() }
        $memory.Dispose()
    }
}

function Test-KxManifestSignature([byte[]]$ManifestBytes, [byte[]]$SignatureBytes) {
    $signatureText = [Text.Encoding]::ASCII.GetString($SignatureBytes).Trim()
    $signature = [Convert]::FromBase64String($signatureText)
    $rsa = New-Object Security.Cryptography.RSACryptoServiceProvider
    try {
        $rsa.PersistKeyInCsp = $false
        $rsa.ImportCspBlob([Convert]::FromBase64String($script:TrustedPublicKeyCspBase64))
        return [bool]$rsa.VerifyData($ManifestBytes, 'SHA256', $signature)
    } finally { $rsa.Dispose() }
}

function Test-KxSha256([string]$Value) { return $Value -cmatch '^[0-9a-f]{64}$' }

function Get-KxChannelManifest([byte[]]$ManifestBytes) {
    $encoding = New-Object Text.UTF8Encoding($false, $true)
    $json = $encoding.GetString($ManifestBytes) | ConvertFrom-Json -ErrorAction Stop
    if ($json.schemaVersion -ne 1 -or [string]$json.state -cne 'PUBLISHED') { throw 'Signed updater manifest is not a published schema-v1 release.' }
    $sequence = 0
    if (![int]::TryParse([string]$json.sequence, [ref]$sequence) -or $sequence -lt 1) { throw 'Updater release sequence is invalid.' }
    if ([string]$json.minimumBootstrapVersion -cne '1.0.0') { throw 'This release requires a newer Bootstrap. Download the current KxCraft.zip and reimport the instance.' }
    if ([string]$json.updaterVersion -notmatch '^[0-9]+\.[0-9]+\.[0-9]+$') { throw 'Updater version is invalid.' }
    if (!(Test-KxSha256 ([string]$json.bundle.sha256))) { throw 'Updater bundle SHA-256 is invalid.' }
    $bundleLength = 0L
    if (![long]::TryParse([string]$json.bundle.length, [ref]$bundleLength) -or $bundleLength -lt 1 -or $bundleLength -gt $script:MaximumBundleBytes) { throw 'Updater bundle length is invalid.' }
    $bundleUri = $null
    if (![Uri]::TryCreate([string]$json.bundle.url, [UriKind]::Absolute, [ref]$bundleUri)) { throw 'Updater bundle URL is invalid.' }
    Assert-KxBootstrapHttps $bundleUri 'bundle'
    if ($json.files.Count -ne 2) { throw 'Updater manifest must pin exactly two local PowerShell files.' }
    $expectedFiles = @{ 'KxCraft-Updater.ps1' = $null; 'KxCraft-ManagedFiles.ps1' = $null }
    foreach ($file in $json.files) {
        $path = [string]$file.path
        if (!$expectedFiles.ContainsKey($path) -or !(Test-KxSha256 ([string]$file.sha256))) { throw 'Updater file list is invalid.' }
        $length = 0L
        if (![long]::TryParse([string]$file.length, [ref]$length) -or $length -lt 1 -or $length -gt 1048576) { throw 'Updater file length is invalid.' }
        if ($null -ne $expectedFiles[$path]) { throw 'Updater file list contains a duplicate path.' }
        $expectedFiles[$path] = [pscustomobject]@{ Sha256 = [string]$file.sha256; Length = $length }
    }
    if ($expectedFiles.Values -contains $null) { throw 'Updater manifest omits a required local file.' }
    $channelProperties = @($json.channels.PSObject.Properties | Where-Object { $_.MemberType -eq 'NoteProperty' })
    if ($Channel -cne 'KxCraft') { throw 'Only the permanent KxCraft channel is supported.' }
    if ($channelProperties.Count -eq 1 -and $channelProperties[0].Name -ceq 'KxCraft') {
        $channelInfo = $json.channels.KxCraft
    }
    elseif ($channelProperties.Count -eq 1 -and (Get-KxSha256Bytes $ManifestBytes) -ceq $script:MigrationManifestSha256) {
        # One-time bridge for the exact signed sequence-3 manifest already live.
        # Do not use its obsolete channel or Updater 1.0.1 pins: this Bootstrap
        # carries the immutable 1.0.2 bundle and permanent KxCraft route pins.
        $priorChannel = $channelProperties[0].Value
        if ($sequence -ne 3 -or [string]$json.updaterVersion -cne '1.0.1' -or [string]$priorChannel.packVersion -cne '1.0.11' -or
            [string]$priorChannel.packTomlSha256 -cne $script:MigrationOldPackTomlSha256 -or [int]$priorChannel.modCount -ne 199) {
            throw 'The signed pre-migration manifest does not match the pinned KxCraft transition state.'
        }
        $migrationBundleUri = [Uri]$script:MigrationBundleUrl
        Assert-KxBootstrapHttps $migrationBundleUri 'bundle'
        $migrationFilePins = [Collections.Generic.List[object]]::new()
        foreach ($name in $script:MigrationUpdaterFiles.Keys) {
            $pin = $script:MigrationUpdaterFiles[$name]
            $migrationFilePins.Add([pscustomobject]@{ path=[string]$name; length=[long]$pin.Length; sha256=[string]$pin.Sha256 })
        }
        $migrationManifest = [pscustomobject]@{
            schemaVersion = 1
            state = 'PUBLISHED'
            sequence = $script:MigrationSequence
            minimumBootstrapVersion = '1.0.0'
            updaterVersion = $script:MigrationUpdaterVersion
            bundle = [pscustomobject]@{ url=$script:MigrationBundleUrl; length=$script:MigrationBundleLength; sha256=$script:MigrationBundleSha256 }
            files = @($migrationFilePins.ToArray())
            channels = [pscustomobject]@{ KxCraft=[pscustomobject]@{ packVersion='1.0.11'; packTomlUrl=$script:PackTomlUrl; packTomlSha256=$script:MigrationKxCraftPackTomlSha256; modCount=199 } }
        }
        $migrationFiles = @{}
        foreach ($name in $script:MigrationUpdaterFiles.Keys) { $migrationFiles[[string]$name] = $script:MigrationUpdaterFiles[$name] }
        return [pscustomobject]@{
            Manifest=$migrationManifest; Sequence=$script:MigrationSequence; BundleUri=$migrationBundleUri; Files=$migrationFiles
            PackUrl=$script:PackTomlUrl; PackHash=$script:MigrationKxCraftPackTomlSha256; ModCount=199; PackVersion='1.0.11'
            TrustedManifestSha256=(Get-KxSha256Bytes $ManifestBytes); MigrationRequired=$true
        }
    }
    else { throw 'The signed updater manifest must contain exactly the permanent KxCraft channel.' }
    $packUrl = [string]$channelInfo.packTomlUrl
    if ($packUrl -cne $script:PackTomlUrl) { throw 'The configured Packwiz URL does not match the permanent KxCraft URL.' }
    if (!(Test-KxSha256 ([string]$channelInfo.packTomlSha256))) { throw 'KxCraft Packwiz manifest SHA-256 is invalid.' }
    $modCount = 0
    if (![int]::TryParse([string]$channelInfo.modCount, [ref]$modCount) -or $modCount -lt 1 -or $modCount -gt 512) { throw 'KxCraft channel does not pin a valid bounded mod inventory.' }
    if ([string]$channelInfo.packVersion -notmatch '^\d+\.\d+\.\d+$') { throw 'KxCraft Packwiz version is invalid.' }
    return [pscustomobject]@{ Manifest=$json; Sequence=$sequence; BundleUri=$bundleUri; Files=$expectedFiles; PackUrl=$packUrl; PackHash=[string]$channelInfo.packTomlSha256; ModCount=$modCount; PackVersion=[string]$channelInfo.packVersion; TrustedManifestSha256=(Get-KxSha256Bytes $ManifestBytes); MigrationRequired=$false }
}

function Write-KxAtomicJson([string]$Path, [object]$Value) {
    $parent = Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    $temporary = $Path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
    $jsonText = ConvertTo-Json -InputObject $Value -Depth 20
    [IO.File]::WriteAllText($temporary, $jsonText, (New-Object Text.UTF8Encoding($false)))
    if (Test-Path -LiteralPath $Path -PathType Leaf) {
        $backup = $Path + '.previous'
        if (Test-Path -LiteralPath $backup) { Remove-Item -LiteralPath $backup -Force }
        [IO.File]::Replace($temporary, $Path, $backup, $true)
    } else { [IO.File]::Move($temporary, $Path) }
}

function Expand-KxVerifiedBundle([byte[]]$Bytes, [hashtable]$Files, [string]$Destination) {
    Add-Type -AssemblyName System.IO.Compression
    $memory = New-Object IO.MemoryStream(,$Bytes)
    $archive = New-Object IO.Compression.ZipArchive($memory, [IO.Compression.ZipArchiveMode]::Read, $false)
    try {
        if ($archive.Entries.Count -ne 2) { throw 'Updater ZIP contains unexpected files.' }
        $seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
        foreach ($entry in $archive.Entries) {
            $path = [string]$entry.FullName
            if (!$Files.ContainsKey($path) -or !$seen.Add($path) -or $path.Contains('/') -or $path.Contains('\')) { throw 'Updater ZIP contains an unsafe or unexpected path.' }
            if ([long]$entry.Length -ne [long]$Files[$path].Length) { throw ('Updater component length mismatch: ' + $path) }
            $target = Join-Path $Destination $path
            $input = $entry.Open()
            $output = [IO.File]::Open($target, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
            $sha = [Security.Cryptography.SHA256]::Create()
            try {
                $buffer = New-Object byte[] 32768
                while (($read = $input.Read($buffer, 0, $buffer.Length)) -gt 0) { $output.Write($buffer,0,$read); [void]$sha.TransformBlock($buffer,0,$read,$buffer,0) }
                [void]$sha.TransformFinalBlock((New-Object byte[] 0),0,0)
                $actual = ([BitConverter]::ToString($sha.Hash)).Replace('-','').ToLowerInvariant()
            } finally { $sha.Dispose(); $output.Dispose(); $input.Dispose() }
            if ($actual -cne [string]$Files[$path].Sha256) { throw ('Updater component SHA-256 mismatch: ' + $path) }
        }
        if ($seen.Count -ne $Files.Count) { throw 'Updater ZIP is missing a required component.' }
    } finally { $archive.Dispose(); $memory.Dispose() }
}

function ConvertTo-KxProcessArgument([string]$Value) {
    if ($Value -notmatch '[\s"]') { return $Value }
    $escaped = $Value -replace '(\\*)"','$1$1\"'
    $escaped = $escaped -replace '(\\+)$','$1$1'
    return '"' + $escaped + '"'
}

function Test-KxBootstrapTransientTransportError([Exception]$Exception) {
    $pending = New-Object 'System.Collections.Generic.Stack[System.Exception]'
    if ($Exception) { $pending.Push($Exception) }
    $seen = 0
    $transient = $false
    $permanent = $false
    while ($pending.Count -gt 0 -and $seen -lt 48) {
        $current = $pending.Pop(); $seen++
        if ($current.InnerException) { $pending.Push($current.InnerException) }
        if ($current -is [AggregateException]) { foreach($inner in $current.InnerExceptions){ if($inner){$pending.Push($inner)} } }
        if ($current -is [Security.Authentication.AuthenticationException] -or $current -is [Security.Cryptography.CryptographicException]) { return $false }
        if ($current -is [Net.WebException]) {
            if ($current.Status.ToString() -in @('TrustFailure','SecureChannelFailure')) { return $false }
            if ($current.Response -is [Net.HttpWebResponse]) {
                $status = [int]$current.Response.StatusCode
                if ($status -in @(408,425,429,500,502,503,504)) { $transient = $true } else { $permanent = $true }
                continue
            }
            if ($current.Status.ToString() -in @('NameResolutionFailure','ConnectFailure','ConnectionClosed','KeepAliveFailure','ReceiveFailure','SendFailure','Timeout','RequestCanceled','ConnectionLimit','PipelineFailure','ProxyFailure','ProxyNameResolutionFailure','Truncated')) { $transient = $true }
            else { $permanent = $true }
            continue
        }
        if ($current -is [OperationCanceledException] -or $current -is [TimeoutException]) { $transient = $true; continue }
        if ($current -is [IO.IOException]) { $transient = $true; continue }
    }
    return ($transient -and !$permanent)
}

function Get-KxUpdaterCacheRoot([string]$MinecraftDirectory) {
    $root = Join-Path $MinecraftDirectory '.kxcraft\updaters\KxCraft\cache'
    $cursor = [IO.Path]::GetFullPath($MinecraftDirectory)
    foreach($segment in @('.kxcraft','updaters','KxCraft','cache')) {
        $cursor = Join-Path $cursor $segment
        if (Test-Path -LiteralPath $cursor) {
            $item = Get-Item -LiteralPath $cursor -Force
            if (!$item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Updater manifest cache path contains a non-directory or reparse point.' }
        } else { [IO.Directory]::CreateDirectory($cursor) | Out-Null }
    }
    return $root
}

function Write-KxManifestCache([string]$MinecraftDirectory, [byte[]]$ManifestBytes, [byte[]]$SignatureBytes, [object]$Release) {
    $cacheRoot = Get-KxUpdaterCacheRoot $MinecraftDirectory
    $sequenceName = ([int]$Release.Sequence).ToString([Globalization.CultureInfo]::InvariantCulture)
    $final = Join-Path $cacheRoot $sequenceName
    if (Test-Path -LiteralPath $final) {
        $item = Get-Item -LiteralPath $final -Force
        if (!$item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Signed manifest cache sequence path is unsafe.' }
        $cachedManifest = [IO.File]::ReadAllBytes((Join-Path $final 'manifest.json'))
        $cachedSignature = [IO.File]::ReadAllBytes((Join-Path $final 'manifest.sig'))
        if ((Get-KxSha256Bytes $cachedManifest) -cne (Get-KxSha256Bytes $ManifestBytes) -or
            [Convert]::ToBase64String($cachedSignature) -cne [Convert]::ToBase64String($SignatureBytes)) { throw 'A signed updater sequence is already cached with different bytes.' }
        return
    }
    $stage = Join-Path $cacheRoot ('.stage-' + [Guid]::NewGuid().ToString('N'))
    [IO.Directory]::CreateDirectory($stage) | Out-Null
    try {
        [IO.File]::WriteAllBytes((Join-Path $stage 'manifest.json'),$ManifestBytes)
        [IO.File]::WriteAllBytes((Join-Path $stage 'manifest.sig'),$SignatureBytes)
        if (!(Test-KxManifestSignature ([IO.File]::ReadAllBytes((Join-Path $stage 'manifest.json'))) ([IO.File]::ReadAllBytes((Join-Path $stage 'manifest.sig'))))) { throw 'Cached updater manifest did not pass RSA verification.' }
        [IO.Directory]::Move($stage,$final)
    } catch {
        $stageFull = [IO.Path]::GetFullPath($stage)
        $cacheRootFull = [IO.Path]::GetFullPath($cacheRoot).TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
        if ($stageFull.StartsWith($cacheRootFull,[StringComparison]::OrdinalIgnoreCase) -and (Split-Path -Leaf $stageFull) -match '^\.stage-[0-9a-f]{32}$' -and (Test-Path -LiteralPath $stageFull -PathType Container) -and (((Get-Item -LiteralPath $stageFull -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -eq 0)) { Remove-Item -LiteralPath $stageFull -Recurse -Force }
        throw
    }
}

function Get-KxCachedRelease([string]$MinecraftDirectory, [object]$OldState) {
    $cacheRoot = Join-Path $MinecraftDirectory '.kxcraft\updaters\KxCraft\cache'
    if (!(Test-Path -LiteralPath $cacheRoot -PathType Container)) { throw 'No previously authenticated updater manifest is cached; this Bootstrap cannot start offline yet.' }
    $directories = @(Get-ChildItem -LiteralPath $cacheRoot -Directory -Force | Where-Object { $_.Name -match '^[1-9][0-9]{0,8}$' } | Sort-Object { [int]$_.Name } -Descending)
    foreach($directory in $directories) {
        if (($directory.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { continue }
        $manifestPath = Join-Path $directory.FullName 'manifest.json'
        $signaturePath = Join-Path $directory.FullName 'manifest.sig'
        if (!(Test-Path -LiteralPath $manifestPath -PathType Leaf) -or !(Test-Path -LiteralPath $signaturePath -PathType Leaf)) { continue }
        $manifestBytes = [IO.File]::ReadAllBytes($manifestPath)
        $signatureBytes = [IO.File]::ReadAllBytes($signaturePath)
        if ($manifestBytes.Length -gt $script:MaximumManifestBytes -or $signatureBytes.Length -gt 16384) { continue }
        if (!(Test-KxManifestSignature $manifestBytes $signatureBytes)) { throw 'Cached updater manifest signature is invalid; offline fallback is rejected.' }
        $release = Get-KxChannelManifest $manifestBytes
        if ($release.Sequence -ne [int]$directory.Name) { throw 'Cached updater manifest sequence does not match its local cache path.' }
        if ($OldState -and $release.Sequence -lt [int]$OldState.sequence) { continue }
        if ($OldState -and $release.Sequence -eq [int]$OldState.sequence -and [string]$OldState.manifestSha256 -and
            [string]$OldState.manifestSha256 -cne [string]$release.TrustedManifestSha256) { throw 'Cached updater manifest conflicts with the locally activated sequence.' }
        $versionKey = [string]$release.Manifest.updaterVersion + '-' + ([string]$release.Manifest.bundle.sha256).Substring(0,12)
        if ($OldState -and [string]$OldState.bundleSha256 -ceq [string]$release.Manifest.bundle.sha256 -and
            [string]$OldState.installDirectoryName -match '^[0-9]+\.[0-9]+\.[0-9]+-[0-9a-f]{12}(?:-repair-[0-9a-f]{8})?$') { $versionKey = [string]$OldState.installDirectoryName }
        $versionDirectory = Join-Path (Join-Path (Join-Path $MinecraftDirectory '.kxcraft\updaters') 'KxCraft') $versionKey
        $installedOk = Test-Path -LiteralPath $versionDirectory -PathType Container
        if ($installedOk) {
            foreach($name in $release.Files.Keys) {
                $filePath = Join-Path $versionDirectory $name
                if (!(Test-Path -LiteralPath $filePath -PathType Leaf) -or (Get-KxSha256Bytes ([IO.File]::ReadAllBytes($filePath))) -cne [string]$release.Files[$name].Sha256) { $installedOk=$false; break }
            }
        }
        if (!$installedOk) { continue }
        $release | Add-Member -NotePropertyName TrustedManifestBytes -NotePropertyValue $manifestBytes
        $release | Add-Member -NotePropertyName TrustedSignatureBytes -NotePropertyValue $signatureBytes
        $release | Add-Member -NotePropertyName InstallDirectoryName -NotePropertyValue $versionKey
        $release | Add-Member -NotePropertyName InstallDirectory -NotePropertyValue $versionDirectory
        $release | Add-Member -NotePropertyName FromCache -NotePropertyValue $true
        return $release
    }
    throw 'No cached signed updater has a complete, locally verified installation; Minecraft launch is blocked.'
}

function Write-KxBootstrapRunMetrics([string]$MinecraftDirectory, [Diagnostics.Stopwatch]$Timer, [object]$Release, [switch]$Offline, [string]$Outcome = 'COMPLETE') {
    $updaterMetricsPath = Join-Path $MinecraftDirectory '.kxcraft\prelaunch\updater-run.json'
    $updaterMetrics = $null
    if (Test-Path -LiteralPath $updaterMetricsPath -PathType Leaf) {
        try { $updaterMetrics = Get-Content -LiteralPath $updaterMetricsPath -Raw | ConvertFrom-Json -ErrorAction Stop } catch { $updaterMetrics = $null }
    }
    if (!$updaterMetrics -or [string]$updaterMetrics.runId -cne $script:BootstrapRunId) { $updaterMetrics = $null }
    $updaterRequests = if ($updaterMetrics) { [int]$updaterMetrics.updaterHttpRequests } else { $null }
    $contentRequests = if ($updaterMetrics) { [int]$updaterMetrics.selectiveContentHttpRequests } else { $null }
    $updaterHttpWait = if ($updaterMetrics) { [double]$updaterMetrics.updaterHttpWaitMilliseconds } else { 0.0 }
    $contentHttpWait = if ($updaterMetrics) { [double]$updaterMetrics.selectiveContentHttpWaitMilliseconds } else { 0.0 }
    $localIntegrityVerification = if ($updaterMetrics) { [double]$updaterMetrics.localIntegrityVerificationMilliseconds } else { 0.0 }
    $packwizRuns = if ($updaterMetrics) { [int]$updaterMetrics.packwizRuns } else { $null }
    $packwizRequests = if ($updaterMetrics -and $null -ne $updaterMetrics.packwizHttpRequests) { [int]$updaterMetrics.packwizHttpRequests } else { $null }
    $totalRequests = if (!$updaterMetrics) { $null } elseif ($null -eq $packwizRequests) { $null } else { $script:BootstrapHttpRequestCount + $updaterRequests + $contentRequests + $packwizRequests }
    $updaterBytes = if ($updaterMetrics) { [long]$updaterMetrics.updaterHttpBytes } else { 0L }
    $contentBytes = if ($updaterMetrics) { [long]$updaterMetrics.selectiveContentHttpBytes } else { 0L }
    $packwizBytes = if ($updaterMetrics -and $null -ne $updaterMetrics.packwizHttpBytes) { [long]$updaterMetrics.packwizHttpBytes } else { $null }
    $totalBytes = if (!$updaterMetrics -or $null -eq $packwizBytes) { $null } else { $script:BootstrapHttpBytes + $updaterBytes + $contentBytes + $packwizBytes }
    $metrics = [ordered]@{
        schemaVersion=1; result=$Outcome; sequence=[int]$Release.Sequence; updaterVersion=[string]$Release.Manifest.updaterVersion
        offline=[bool]$Offline; bootstrapHttpRequests=$script:BootstrapHttpRequestCount; bootstrapHttpBytes=$script:BootstrapHttpBytes
        updaterHttpRequests=$updaterRequests; selectiveContentHttpRequests=$contentRequests; packwizRuns=$packwizRuns; packwizHttpRequests=$packwizRequests
        totalHttpRequests=$totalRequests; updaterHttpBytes=$updaterBytes; contentHttpBytes=$contentBytes; packwizHttpBytes=$packwizBytes; totalHttpBytes=$totalBytes
        bootstrapHttpWaitMilliseconds=[Math]::Round([double]$script:BootstrapHttpWaitMilliseconds,3)
        updaterHttpWaitMilliseconds=[Math]::Round($updaterHttpWait,3); selectiveContentHttpWaitMilliseconds=[Math]::Round($contentHttpWait,3)
        totalNetworkWaitMilliseconds=[Math]::Round(([double]$script:BootstrapHttpWaitMilliseconds + $updaterHttpWait + $contentHttpWait),3)
        localIntegrityVerificationMilliseconds=[Math]::Round($localIntegrityVerification,3)
        elapsedMilliseconds=[Math]::Round($Timer.Elapsed.TotalMilliseconds,3); recordedAtUtc=[DateTime]::UtcNow.ToString('o')
    }
    $parent = Join-Path $MinecraftDirectory '.kxcraft\prelaunch'
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    Write-KxAtomicJson (Join-Path $parent 'last-run.json') $metrics
    Write-Output ("KxCraft total pre-launch: http={0}; Packwiz runs={1}; elapsedMs={2}" -f $(if($null -eq $totalRequests){'PowerShell-only; Packwiz traffic not counted'}else{$totalRequests}),$packwizRuns,$metrics.elapsedMilliseconds)
}

try {
    $timer = [Diagnostics.Stopwatch]::StartNew()
    $script:BootstrapHttpRequestCount = 0
    $script:BootstrapHttpBytes = 0L
    $script:BootstrapHttpWaitMilliseconds = 0.0
    $script:BootstrapRunId = [Guid]::NewGuid().ToString('N')
    if ([string]::IsNullOrWhiteSpace($env:INST_MC_DIR)) { throw 'Prism did not provide INST_MC_DIR.' }
    $minecraft = [IO.Path]::GetFullPath($env:INST_MC_DIR)
    if (!(Test-Path -LiteralPath $minecraft -PathType Container)) { throw 'Prism Minecraft directory does not exist.' }
    $kxRoot = Join-Path $minecraft '.kxcraft'
    $channelRoot = Join-Path (Join-Path $kxRoot 'updaters') $Channel
    [IO.Directory]::CreateDirectory($channelRoot) | Out-Null
    foreach($path in @($kxRoot,(Join-Path $kxRoot 'updaters'),$channelRoot)) {
        $item = Get-Item -LiteralPath $path -Force
        if (!$item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Updater state path contains a non-directory or reparse point.' }
    }
    $statePath = Join-Path $channelRoot 'active.json'
    $oldState = $null
    if (Test-Path -LiteralPath $statePath) {
        $stateItem = Get-Item -LiteralPath $statePath -Force
        if (!$stateItem.PSIsContainer -and (($stateItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -eq 0)) {
            try { $oldState = Get-Content -LiteralPath $statePath -Raw | ConvertFrom-Json -ErrorAction Stop }
            catch { throw 'Local updater activation state is corrupt; preserved without changes.' }
        } else { throw 'Local updater activation state is not a regular file; preserved without changes.' }
        if ($oldState.schemaVersion -ne 1 -or [string]$oldState.channel -cne $Channel -or [int]$oldState.sequence -lt 0) { throw 'Local updater activation state has an unsupported schema.' }
    }

    $manifestUri = [Uri]$script:ManifestUrl
    $sigUri = [Uri]($script:ManifestUrl -replace 'manifest\.json$','manifest.sig')
    $release = $null
    $offline = $false
    $manifestBytes = $null
    $signatureBytes = $null
    try {
        $manifestBytes = Get-KxHttpsBytes $manifestUri $script:MaximumManifestBytes 'manifest' $timer
        $signatureBytes = Get-KxHttpsBytes $sigUri 16384 'signature' $timer
        if (!(Test-KxManifestSignature $manifestBytes $signatureBytes)) { throw 'Updater manifest signature is invalid; no local files were changed.' }
        $release = Get-KxChannelManifest $manifestBytes
        if ($oldState -and [int]$oldState.sequence -gt $release.Sequence) { throw 'Signed updater sequence is older than this installation; refusing rollback.' }
        if ($oldState -and [int]$oldState.sequence -eq $release.Sequence -and [string]$oldState.bundleSha256 -cne [string]$release.Manifest.bundle.sha256) { throw 'Signed updater sequence conflicts with the locally trusted version.' }
        if ($release.MigrationRequired -and $oldState -and [int]$oldState.sequence -eq [int]$release.Sequence -and [string]$oldState.manifestSha256 -cne $script:MigrationManifestSha256) {
            throw 'The pre-migration bridge is no longer accepted after the permanent sequence has been trusted.'
        }

        $versionKey = [string]$release.Manifest.updaterVersion + '-' + ([string]$release.Manifest.bundle.sha256).Substring(0,12)
        if ($oldState -and [string]$oldState.bundleSha256 -ceq [string]$release.Manifest.bundle.sha256 -and
            [string]$oldState.installDirectoryName -match '^[0-9]+\.[0-9]+\.[0-9]+-[0-9a-f]{12}(?:-repair-[0-9a-f]{8})?$') { $versionKey = [string]$oldState.installDirectoryName }
        $versionDirectory = Join-Path $channelRoot $versionKey
        $installedOk = $false
        if (Test-Path -LiteralPath $versionDirectory -PathType Container) {
            $installedOk = $true
            foreach ($name in $release.Files.Keys) {
                $localFile = Join-Path $versionDirectory $name
                if (!(Test-Path -LiteralPath $localFile -PathType Leaf) -or (Get-KxSha256Bytes ([IO.File]::ReadAllBytes($localFile))) -cne [string]$release.Files[$name].Sha256) { $installedOk = $false; break }
            }
        }
        if (!$installedOk) {
            if (Test-Path -LiteralPath $versionDirectory) {
                $versionKey = [string]$release.Manifest.updaterVersion + '-' + ([string]$release.Manifest.bundle.sha256).Substring(0,12) + '-repair-' + ([Guid]::NewGuid().ToString('N').Substring(0,8))
                $versionDirectory = Join-Path $channelRoot $versionKey
            }
            Write-Output ('KxCraft: verificando el actualizador ' + $release.Manifest.updaterVersion + '...')
            $bundleBytes = Get-KxHttpsBytes $release.BundleUri $script:MaximumBundleBytes 'bundle' $timer -AllowUpdateDownload
            if ($bundleBytes.Length -ne [long]$release.Manifest.bundle.length -or (Get-KxSha256Bytes $bundleBytes) -cne [string]$release.Manifest.bundle.sha256) { throw 'Updater bundle integrity check failed; previous version remains active.' }
            $stage = Join-Path $channelRoot ('.stage-' + [Guid]::NewGuid().ToString('N'))
            [IO.Directory]::CreateDirectory($stage) | Out-Null
            try {
                Expand-KxVerifiedBundle $bundleBytes $release.Files $stage
                [IO.Directory]::Move($stage, $versionDirectory)
            } catch {
                $stageFull = [IO.Path]::GetFullPath($stage)
                $rootFull = [IO.Path]::GetFullPath($channelRoot).TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
                if ($stageFull.StartsWith($rootFull,[StringComparison]::OrdinalIgnoreCase) -and (Split-Path -Leaf $stageFull) -match '^\.stage-[0-9a-f]{32}$' -and (Test-Path -LiteralPath $stageFull -PathType Container)) { Remove-Item -LiteralPath $stageFull -Recurse -Force }
                throw
            }
        }
        $release | Add-Member -NotePropertyName InstallDirectoryName -NotePropertyValue $versionKey
        $release | Add-Member -NotePropertyName InstallDirectory -NotePropertyValue $versionDirectory
        $release | Add-Member -NotePropertyName FromCache -NotePropertyValue $false
        Write-KxManifestCache $minecraft $manifestBytes $signatureBytes $release
    } catch {
        $transientNetworkFailure = $false
        if ($_.Exception -and $_.Exception.Data -and $_.Exception.Data.Contains('KxBootstrapTransientTransport')) {
            $transientNetworkFailure = [bool]$_.Exception.Data['KxBootstrapTransientTransport']
        }
        if (!$transientNetworkFailure) { throw }
        Write-Warning $_.Exception.Message
        Write-Output 'KxCraft: GitHub no respondió a tiempo; se intentará continuar con la última instalación autenticada y completa.'
        $release = Get-KxCachedRelease $minecraft $oldState
        $offline = $true
        $manifestBytes = $release.TrustedManifestBytes
        $signatureBytes = $release.TrustedSignatureBytes
        $versionKey = $release.InstallDirectoryName
        $versionDirectory = $release.InstallDirectory
    }

    if ($null -eq $release) { throw 'No signed updater release is available.' }
    $packBootstrap = Join-Path $versionDirectory 'KxCraft-Updater.ps1'
    $powershell = Join-Path $PSHOME 'powershell.exe'
    if (!(Test-Path -LiteralPath $powershell -PathType Leaf)) { $powershell = Join-Path $env:WINDIR 'System32\WindowsPowerShell\v1.0\powershell.exe' }
    if (!(Test-Path -LiteralPath $powershell -PathType Leaf)) { throw 'Windows PowerShell 5.1 could not be located.' }
    $remainingBudget = [Math]::Max(0,[int][Math]::Floor(5000 - $timer.Elapsed.TotalMilliseconds))
    $newState = [pscustomobject]@{ schemaVersion=1; channel=$Channel; sequence=$release.Sequence; updaterVersion=[string]$release.Manifest.updaterVersion; bundleSha256=[string]$release.Manifest.bundle.sha256; installDirectoryName=$versionKey; manifestSha256=[string]$release.TrustedManifestSha256; activatedAtUtc=[DateTime]::UtcNow.ToString('o') }
    $argList = @('-NoLogo','-NoProfile','-ExecutionPolicy','Bypass','-File',$packBootstrap,'-PackTomlUrl',$release.PackUrl,'-MinecraftDirectory',$minecraft,'-ExpectedPackSha256',$release.PackHash,'-ExpectedModCount',[string]$release.ModCount,'-NetworkBudgetMilliseconds',[string]$remainingBudget,'-BootstrapRunId',$script:BootstrapRunId,'-BootstrapHttpRequests',[string]$script:BootstrapHttpRequestCount,'-BootstrapHttpBytes',[string]$script:BootstrapHttpBytes,'-BootstrapHttpWaitMilliseconds',[string][Math]::Floor($script:BootstrapHttpWaitMilliseconds),'-BootstrapElapsedMilliseconds',[string][Math]::Floor($timer.Elapsed.TotalMilliseconds))
    if ($offline) { $argList += '-UseAuthenticatedOfflineState' }
    $encodedArgs = ($argList | ForEach-Object { ConvertTo-KxProcessArgument ([string]$_) }) -join ' '
    $process = Start-Process -FilePath $powershell -ArgumentList $encodedArgs -WorkingDirectory $minecraft -Wait -PassThru -NoNewWindow -ErrorAction Stop
    if ($process.ExitCode -eq 11) {
        try { Write-KxBootstrapRunMetrics $minecraft $timer $release -Offline:$offline -Outcome 'UPDATE_DEFERRED_LAST_COMPLETE_LAUNCH' } catch { Write-Warning ('KxCraft bootstrap metrics could not be saved: ' + $_.Exception.Message) }
        Write-Output 'KxCraft: la distribución no respondió durante la actualización. Se mantiene el estado anterior y se permite iniciar Minecraft.'
        exit 0
    }
    if ($process.ExitCode -ne 0) { throw ('Versioned updater failed with exit code ' + $process.ExitCode + '; Minecraft will not start.') }
    Write-KxAtomicJson $statePath $newState
    try { Write-KxBootstrapRunMetrics $minecraft $timer $release -Offline:$offline } catch { Write-Warning ('KxCraft bootstrap metrics could not be saved: ' + $_.Exception.Message) }
    Write-Output 'KxCraft: actualización verificada. Minecraft puede iniciarse.'
    exit 0
} catch {
    Stop-KxBootstrap $_.Exception.Message
}
