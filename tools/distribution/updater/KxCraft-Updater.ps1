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
$script:KxUpdaterVersion = '1.0.7'
$script:KxBootstrapManifestCacheReady = $false
$script:KxCurrentStage = 'startup'
$script:KxCurrentRemoteContext = [pscustomobject]@{ Stage = 'startup'; Url = '(not applicable)' }
$script:KxRollbackStatus = 'not-started'
$script:KxFastStateRelativePath = '.kxcraft/prelaunch/fast-state.json'
$script:KxPendingUpdateRelativePath = '.kxcraft/prelaunch/update-in-progress.json'
$script:KxPublishedBootstrapSha256 = '5e50a9de2d8118c0b7f1148a4778050f461c12a8279b94b63f6c99ed3d3c4946'
$script:KxPreviousMigratedBootstrapSha256 = 'afa2641e5b4d1090f258490da72f22bc5b1cd2c9a8f724f4f4f1b7d37a962ae1'
$script:KxNewBootstrapSha256 = '95207a80d2437815b5d8ea11c0a50e5cdbe6784c788f07c707732773f23951b0'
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
        $path = Join-Path $directory ("kxcraft-updater-1.0.7-$stamp.txt")
        $lines = @(
            'KxCraft Updater 1.0.7 pre-launch failure',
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

function Get-KxSha256ForPackwizSha512([string]$Url, [string]$ExpectedSha512, [string]$Relative, [string]$Filename) {
    Assert-KxCraftImmutableModUrl $Url $Relative $Filename
    $request = [Net.HttpWebRequest]::Create([Uri]$Url)
    $request.Method = 'GET'
    $request.AllowAutoRedirect = $false
    $request.ProtocolVersion = [Version]'1.1'
    $request.Timeout = 30000
    $request.ReadWriteTimeout = 30000
    $request.UserAgent = 'KxCraft-Updater/1.0.5'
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
    if ($gate.schemaVersion -ne 1 -or [string]$gate.state -cne 'PUBLISHED') {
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
    return [pscustomobject]@{ ModCount = $modCount; ModMetafiles = @((Get-TomlBlocks $indexText) | Where-Object { (Get-TomlString $_ 'file') -match '^mods/[^/]+\.pw\.toml$' }).Count; ShaderMetafiles = @((Get-TomlBlocks $indexText) | Where-Object { (Get-TomlString $_ 'file') -match '^shaderpacks/[^/]+\.zip\.pw\.toml$' }).Count; PackTomlSha256 = (Get-Sha256Bytes $packBytes); PackIndexUri=$indexUri; ManagedFiles = $managedFiles; ManagedUrls=$managedUrls; OfficialShaderName=$officialShaderName; ShaderCount=$shaderPaths.Count }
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
    return [pscustomobject]@{ ManagedFiles = $managedFiles; PackTomlSha256 = $packTomlSha256; ModCount = $expectedMods.Count; OfficialShaderName=$officialShaderName; ShaderCount=$shaderPaths.Count }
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
    if ($fast.schemaVersion -ne 1 -or $fast.complete -ne $true -or [string]$fast.packTomlSha256 -cne $PackSha256 -or [int]$fast.modCount -ne $ExpectedModCount) {
        return [pscustomobject]@{ Valid=$false; Reason='cached release pin or schema changed' }
    }
    if ($null -eq $fast.PSObject.Properties['officialShaderName'] -or $null -eq $fast.PSObject.Properties['shaderCount'] -or $null -eq $fast.PSObject.Properties['files']) {
        return [pscustomobject]@{ Valid=$false; Reason='complete-install receipt predates Packwiz shader management and requires migration' }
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
    foreach ($entry in $entries) {
        $relative = [string]$entry.path
        $hash = [string]$entry.sha256
        $length = 0L
        $ticks = 0L
        $isMod = $relative -match '^mods/[^/]+\.jar$'
        $isShader = $relative -match '^shaderpacks/[^/]+\.zip$'
        $isMarker = $relative -ceq 'config/kxcraft-official-shader.txt'
        if ((!$isMod -and !$isShader -and !$isMarker) -or !$seen.Add($relative) -or $hash -notmatch '^[0-9a-f]{64}$' -or
            ![long]::TryParse([string]$entry.length, [ref]$length) -or $length -lt 1 -or
            ![long]::TryParse([string]$entry.lastWriteUtcTicks, [ref]$ticks) -or $ticks -lt 1 -or
            !$managed.Files.ContainsKey($relative) -or [string]$managed.Files[$relative] -cne $hash) {
            return [pscustomobject]@{ Valid=$false; Reason='fast-state receipt does not match managed ownership records' }
        }
        if ($isMod) { $seenModCount++ }
        if ($isShader) { $seenShaderCount++ }
        $path = Get-LocalPath $root $relative
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { return [pscustomobject]@{ Valid=$false; Reason="managed Packwiz file is missing: $relative" } }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A managed Packwiz file is a reparse point: $relative" }
        if ([long]$item.Length -ne $length -or [long]$item.LastWriteTimeUtc.Ticks -ne $ticks) {
            return [pscustomobject]@{ Valid=$false; Reason="managed Packwiz file stat changed: $relative" }
        }
        if (($VerifyHashes -or $isShader -or $isMarker) -and ((Get-Sha256File $path) -cne $hash)) {
            return [pscustomobject]@{ Valid=$false; Reason="managed Packwiz file hash changed: $relative" }
        }
    }
    if ($seenModCount -ne $ExpectedModCount -or $seenShaderCount -ne [int]$fast.shaderCount) {
        return [pscustomobject]@{ Valid=$false; Reason='fast-state mod/shader count does not match its inventory' }
    }
    return [pscustomobject]@{ Valid=$true; Reason='signed release pin, managed ownership and files match'; Files=$managed.Files; OfficialShaderName=[string]$fast.officialShaderName; ShaderCount=$seenShaderCount }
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
    if ($modFileCount -ne $ModCount -or $shaderFileCount -lt 1 -or $shaderFileCount -gt 32) { throw 'Cannot mark the installation complete: managed mod/shader counts differ from the Packwiz inventory.' }
    $actualOfficial = Get-KxOfficialShaderFromFiles $MinecraftDirectory $ManagedFiles
    if ($actualOfficial -cne (Get-KxOfficialShaderName $OfficialShaderName)) { throw 'Cannot mark the installation complete: the official-shader marker does not match its Packwiz index.' }
    $files = [Collections.Generic.List[object]]::new()
    foreach ($relative in @($ManagedFiles.Keys | Sort-Object)) {
        if ($relative -notmatch '^(?:mods/[^/]+\.jar|shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt)$') { throw "Unsafe Packwiz path while writing fast-state receipt: $relative" }
        $path = Get-LocalPath $MinecraftDirectory $relative
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Cannot mark installation complete; required Packwiz file is missing: $relative" }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Cannot mark a reparse-point Packwiz file as complete: $relative" }
        $hash = Get-Sha256File $path
        if ($hash -cne [string]$ManagedFiles[$relative]) { throw "Cannot mark a changed Packwiz file as complete: $relative" }
        $files.Add([ordered]@{ path=$relative; sha256=$hash; length=[long]$item.Length; lastWriteUtcTicks=[long]$item.LastWriteTimeUtc.Ticks })
    }
    $state = [ordered]@{ schemaVersion=1; complete=$true; packTomlSha256=$PackSha256; modCount=$ModCount; shaderCount=$shaderFileCount; officialShaderName=$actualOfficial; files=@($files.ToArray()); verifiedAtUtc=[DateTime]::UtcNow.ToString('o') }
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
        $backup = $path + '.pre-updater-1.0.7.' + [Guid]::NewGuid().ToString('N') + '.bak'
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
        if ([string]$relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt)$' -or $oldPaths.Contains([string]$relative)) { continue }
        $unownedShader = Get-LocalPath $root ([string]$relative)
        if (Test-Path -LiteralPath $unownedShader) { [void]$oldPaths.Add([string]$relative) }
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
    if ($pending.schemaVersion -ne 1 -or [string]$pending.transactionId -notmatch '^[0-9a-f]{32}$') { throw 'Interrupted Packwiz transaction marker is malformed.' }
    $transactionsRoot = Get-LocalPath $root '.kxcraft/prelaunch/transactions'
    $transactionRoot = Join-Path $transactionsRoot ([string]$pending.transactionId)
    $transactionRoot = Assert-KxPrivateTransactionPath $transactionsRoot $transactionRoot '^[0-9a-f]{32}$'
    $metadataPath = Join-Path $transactionRoot 'transaction.json'
    if (!(Test-Path -LiteralPath $metadataPath -PathType Leaf)) { throw 'Rollback metadata is missing; Minecraft remains blocked until the update is repaired.' }
    $metadata = Get-Content -LiteralPath $metadataPath -Raw | ConvertFrom-Json -ErrorAction Stop
    if ($metadata.schemaVersion -ne 1 -or [string]$metadata.transactionId -cne [string]$pending.transactionId) { throw 'Rollback metadata does not match its transaction marker.' }
    foreach($entry in @($metadata.modBackups)) {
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
    foreach($entry in $assetBackups) {
        $relative = [string]$entry.path
        if ($relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt)$' -or [string]$entry.sha256 -notmatch '^[0-9a-f]{64}$') { throw 'Rollback metadata contains an unsafe shader asset path or hash.' }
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
        $relative = [string]$entry.path
        if ($relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt)$' -or [string]$entry.sha256 -cnotmatch '^[0-9a-f]{64}$') { throw 'Rollback metadata contains an unsafe newly created shader asset path.' }
        $target = Get-LocalPath $root $relative
        if (Test-Path -LiteralPath $target) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf) -or ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A personal or unsafe file occupies a new shader asset path; preserving it: $relative" }
            if ((Get-Sha256File $target) -cne [string]$entry.sha256) { throw "A changed or personal file occupies a new shader asset path; preserving it: $relative" }
            Remove-Item -LiteralPath $target -Force
        }
    }
    foreach($entry in @($metadata.missingOldFiles)) {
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
        $relative = [string]$entry.path
        if ($relative -notmatch '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt)$') { throw 'Rollback metadata contains an unsafe previously-missing shader asset path.' }
        $target = Get-LocalPath $root $relative
        if (Test-Path -LiteralPath $target) {
            if (!(Test-Path -LiteralPath $target -PathType Leaf) -or ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A personal or unsafe file occupies a previously-missing shader asset path; preserving it: $relative" }
            if ([string]$entry.currentSha256 -notmatch '^[0-9a-f]{64}$' -or (Get-Sha256File $target) -cne [string]$entry.currentSha256) { throw "A changed file occupies a previously-missing shader asset path; preserving it: $relative" }
            Remove-Item -LiteralPath $target -Force
        }
    }
    foreach($entry in @($metadata.stateBackups)) {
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
