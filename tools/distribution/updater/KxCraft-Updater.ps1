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
$script:KxUpdaterVersion = '1.0.6'
$script:KxBootstrapManifestCacheReady = $false
$script:KxLaunchWithoutActivation = $false
$script:KxFastStateRelativePath = '.kxcraft/prelaunch/fast-state.json'
$script:KxPendingUpdateRelativePath = '.kxcraft/prelaunch/update-in-progress.json'
$script:KxLegacyPackSha256 = '265c3098a0bdc4ac203740448efe7a1119e8fe156426afc73abe65d24203c4d5'
$script:KxLegacyModCount = 228
$script:KxPublishedBootstrapSha256 = '5e50a9de2d8118c0b7f1148a4778050f461c12a8279b94b63f6c99ed3d3c4946'
$script:KxNewBootstrapSha256 = 'afa2641e5b4d1090f258490da72f22bc5b1cd2c9a8f724f4f4f1b7d37a962ae1'
$script:KxNewBootstrapPlaceholder = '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'
$script:KxOptionsPlaceholder = 'H4sIAAAAAAAEAK1bW4/bNhZ+D5D/UPS9bmYmk6R+a6btNti0yXayLbCLhUBTlMwxLwpJ2eP59XsoyZZ0eCQ5QR+KNNb3Hd7OncxeOC+tWd/8cHv7/JlhzrFg3frF82fWbCxz+Y+cC+/lRioZjuuCKS+ePyvsfn21AlBRK+W5E8Ksg6vhS1nLe86UWN88f+aEyYX7SfrADBfrq+vnz7zUtWIBRhz9rJgp18JnzAFkJ6vfahVkpdhRuL+YMxK+tuJ34pjBfysWAuO7dfxfbWsvVkoUof8Mvwy+OVluBx8L6w6wsAYA/zWrXB3671HU+CPrP25Ow54/+v5jM9D4a95/fah1hagV44NFeSMYEh7nsvJbOVycr5w0gcBxa4KzqkfmzqIRP/cfpdkLA2d9HCMG8+FbhoYZzKI9HQWniCBsMwBJvnsXhB4chpZ5roaDWK2ZQafhFfPbwYotl0y9M0E4xqPy+DG8GkAbZfRbi6ZVXPeYYMtSiY+g+ZUAcXuBoLcDcdrasL1jGkYeo2qzM/ZgBmrVm8JY3NXV8OxgxGhhH+qgpBF+Qag/sOpDUWyTHSoGGLYXn6xVG+Z+jMtpDHgE5gPltiyfBz8OrCzfRxPVoCdoogMlg60GYaurMeAqAVyPAdcJ4GYMuEkAL8eAlwngdgy4TQCvxoBXCeD1GPA6AbwZA94kgB/GgB96gLbgDU0hH6OhFrKcOXrppG8+SZOvnIiHNkbv1ncffv/0x4f3BL5V7/stg+HQse0IuG+AH8Gv3QslGvMakyxBOkgnCgdmsaC/vHbS+pWthFnlwnNsGgMtyI+GacmzovLdEjLw1FzkC0MQvFx6tlGLzGC1zzwYACtFM8UMHIyWhinkXsabDTbOgsjCAby1yLPO6yrY7PP2NK4Ops9rdADF+sf3n75QjBNeIG8Wo1ATPNb3v7775XKB/W+ZeJSTQkfLbY6xEb2RJWfGgPsFxx74NosajTzNcEIkswDN6ecG02x+R5EcS3kQsjvbD3sIOgzFLJvOODKa/b8XzPEtPgUSXzmxlzCHj6APC6oT4UY8hguh7dzfWrvTzO3INZC8TceYTEciCILd4Q/BZYVm4qZg15N50wn3b59EJho0FIXSrGbdjhlfCNeO+3a4mvnD1uzx00Vc8iDj7E6EGOwgl/wF1LB2eFV02hRFfK4hdfnN7sUFkwUP6iAC3yXpEnmmXIFGtlr5lrn5/TtpJKXEdZWqI4XLJ7Txbgtb8ltiwfScI/aDESiXS5VnCFzQjQYacfdEKk9t85gwlI5zSmKRd03IfVuHkDobUoda/s+5vHSPWsKvMhfvTOlELkWXpF820l9S5RyETwpoiwtSgmtNJClNzh6dgv9ClUHkyk5a2Fpi6vKqGD8pdZwlpHpZMVhny7k7chWrvtRaUTE0nN8dRJoyKWi62VEaFec4Q4ozJBVR2dM8/1FLVD55ziq039xWx27TV3Jpw4W2QXDHYKkF8xBlrfVo+zZ4UgMOpDPVwghV7bdZsFlgCunLvgcdthJqFbcgSteQcEDyBXXm1hpcR129GGRpbUqW7a3kEP8TV1kMEuUtmEAmeVLmJcNPCntDYTJIowIo1eVSs9LZGm1n8ZpEdpknnLJ1eaK5c2Ow/KH2ATZG1XqxHqxsbKl0f0x2MLyIeXc4tirBm+r1P9bqdyizF59rppZpUKuOeZAj136e97OWYP45qCNWC5f6MEpAV52K36Pb+1P6pCxJTHMsBQ77J1GwWgFZHOBEfoLEk6huBomNBy2WPkgOw+ZwjgJ+cWEmzqSEU8IT7aurLAgftnHgmEW4VNBEp6YJCAuyYgSoYhRo65vTX5E/WSSfZwBzOTdhsFNKj5UWFiAjy2JjY6n3MUVvLK2uSgeFa4b7Dl8wjZEc3J74Wjk3f8uqXv4tUm5npHSdWJHH79IUduVsiPVjWtTV471ImZ7HYi7DrnJhvI7VRNlpnmNSHdjRn2kbW8LPWpgaK+C5tE44HNIJQXB2PSf+3harzOm2TEWO/xUJVBabk4gmMonNYBNwit5aMspsBjyNbeVhqkRv4GErnMZNjOIlLTo5bT25J+0uHgSrsPFL44Wj597CIdQJvE9ydhFOQJ3kIUbqHPdQXtNNhsEcU9ITic7FPmNKlnMKiDe3NbFtjRK5LYmmUw47ucVbobQImUovEtTsbjXeXRdoTg8DLIOiSR29XrHuKmeEfEy29IzvpkTSODGpMxGO3Icq2jxNPk6PubE2eJr1SDjm4GoO1b18grgJalOdovaM/xxQNFT5GXkpNKxpEkZ6E5TPD5HeK43r54RAXCehOjqhYBcM/1OxfMXyfIaUeuCO5utNiMGe5nbxgh+IKSa5GcHDRKruH81VOocvK/QcAXSPi1nfHAvATOokSxuf5Km+pJAnFbnnwoirb3xgLnzfFLLkjqL0pGFdL7KuCdbNIuuGYH1DNJM7+Isx/F81WO837y2uwdGGt+EVClww3hg1IaB3f8OeYuTywNZkrbkgLzccgYvKkVW1UnMW1EuNOkjAkfmc8XVFgIfWf0ZGzSCwY4U5o5tmt2+uVcb4MvViZxLDsavElwbnvCam0mlW83kWvxEKTUZM4k8pYTLEyKEiUpPHxDRSFhIXqbiFg6g8ODXHHLVqEZep2UHh85DGmYe4fCZr+MlJprrDwm7G9TuUQ+Xt4Vj75NKzQ8aIe2Q5R8pdNBWKVidhEeypsI8S2F2vYJMmnWZsXxsJ8dNk0XtDWdC4OSKvx1FxzDq7vS9m+iCq+WpggrNQC8QvsHF7sTk23aSuU2TabYztFGOEWuqhjCR0nKzp95OmmvCZYcqWrM4lnP2huQiTpqrJHR6fChPOHqyD1T7YY6zedqvCCZg48b6AanZGfgRn/mh4l4linUPKM6Y0aeLi7XPKg/wh00ya+A4hk0HojKtze3paSMnyUgRvSvmkre8aO6v05pG+hqHZRXwaQuTHFw7uGMQmjxvzS6xT1+Orhrzknpxmlm6xXdxd+sbjMqwGlfJZdPJlbbqagIgOE4UEKeQUAVhpBHzI7OYhsZDPdD2WFc0xnS57274PyCTmRNxrKKg5ZMgOTO3g0CTOcR5ppLIH7P2fxjY4Qgtm5kIFxheE3pU0NActRWUr3qUhvHRsg6ujyWnzBPw4v0bCM6kxo3PC7SOI2iQN7Ickz47eM15lmrpqaelTsLTqGpJcc2sBoznclSaUwfKTZjZblbVqmfQFxrswIO0huWIGUkLwuVhBwjStzRJIFoyWTDMakAAbNgKSCcgutDUScomsK6HTnkE/cih0n400zV8tfWx6Z206haPpcTz6Ej0NrHxibA4JhtXZpr8p7Zf8ZmbQdt1ZU5SgmIQdw6k9Z9helvEBGniZeJFk23cRma2IN34wOFLBImyCYKfmR4lv4tIHemHDt/Ar0U/TFKrr9GhpZEKYEc4VkxocpoFacen+bDCldpTV0/I1DU1auqTpWTGYw/ZXNnlFOjO/E+HChT2wXJDP3HZdsYmg8cXG6fzpwhkRusNREhI3/DauK5qpIdpbWPwqrquXKUKdvITp0C8Run06TVfit5TkXASwA+pBCn7v21yctu9tM8fK3Cq16v7E/mQitIetA7OOL8Gq7dHH+F42+zd+aZc12QeuPcnYvigwlwwctcbz+zphlbNQcqdXgBPZ0LS8blb9Ldaeuu94oNqz00JFDrG2012qWNotrRoSaRmOmWK14Vvh+rsH8u3MEhsKCvX1bAV+PGzxG2Y6QV+SBWruAhY1+8JwWla0luTa5Es3tr0cqGKOSB77F4rLpYc9vuwp/pQSQbwsCihJWXn5mY25514AVc7MU6ksKrDkecm8kPic5CvN8iQg6bx9mYD4Tia++W3/PclXHEZ0C8bGgjwL0dmG04VhoiPVvGtIBcViF6IOS55r4IdCWBSkEYcOtBwiEvL5nW87gaY/MT++s/EZwSnx7Rzvgwjpc4Gn1HpJcs40JGbJG/QnrF4kubmV00mL4Tjs4UEwzJmLH1cbaSyvFfwt6YZXyZNrioZ87tiK4sdTFRuTU/SM3SaZ6QC/YSFEVcIZZPIgbUiCKtlghdHptg8pe/KJTEKBrBAoCgqTPrx2gWzBBlvvB7sVH+aRzaczxQlva0go4j8q8Ov/fltIJb7/5+NdfJjz3b3UlRJ/xgdQ8cXsd80/+1o9yerb/z1/9n8HXAuCjzYAAA=='
$script:BootstrapSha256 = 'a8fbb24dc604278e97f4688e82d3d91a318b98efc08d5dbfcbcbcab6443d116c'
$script:InstallerSha256 = 'c9f646908d340d84773948a9a7d98bc1dae250d35e1016dc6e2b8459760b5598'
$script:KxContentManifestUrl = 'https://francho2002.github.io/kxcraft/updater/content/manifest.json'
$script:KxUpdaterManifestUrl = 'https://francho2002.github.io/kxcraft/updater/manifest.json'
$script:KxContentTrustedPublicKeyCspBase64 = 'BgIAAACkAABSU0ExAAwAAAEAAQDVrdlpxrI2oXoq+UeXGeQ9a6ZCUBQCzZeUVC+LuuAEWkxhow3Wh2j3ONqSmRjMXEYahLTiarUlusmPKKyxnbieAlxrqb5R6NMNaf+YSVvttw6sTs2o0lFm1Q3oWAwtjfw65vG4QNd/YNmJDTDT2zMS/mnvBArpRz5uR7+fa8b4zeitHOwCatpxDPX1J0lgTJ0ZiLh7ntAlUQc2yvuFvGkO+d4yC0xH1yvdKmszkFKDokAeRWXYOLPL3oQSev1Dkv8jJdDls+21v7NxwJOQMKO0V62V8GMVrGvyYLgp2SWUfDNSjdYRMMHe4DLGtK4ybLmUbOR1IeFN47LtJHsYd7HTYpyAifziHRJuzwbW11lrY7eXs11TTm6UDw86iaY7djcDXb/GSvVYQ+FtKoZMuZikzUgCvOi1+bdPnG6cz2oKen8WL8xiVojAX6tCifGp9RkBjpS2H3rdJdqUFPuwh7AMgfbWmwYMkWmELl8ZZgfeBwEBGQzDp3NQsBz3SimpO7k='
$script:KxUpdaterTrustedPublicKeyCspBase64 = $script:KxContentTrustedPublicKeyCspBase64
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
    $seenModPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    $managedFiles = @{}
    foreach ($block in (Get-TomlBlocks $indexText)) {
        $relative = Get-TomlString $block 'file'
        $hash = Get-TomlString $block 'hash'
        if ($hash -notmatch '^[0-9a-fA-F]{64}$') { throw "Invalid Packwiz index hash: $relative" }
        if ($block -match '(?m)^metafile\s*=\s*true\s*$') {
            if ($relative -notmatch '^mods/[^/]+\.pw\.toml$') { throw "Non-mod metafile in client manifest: $relative" }
            if (!$seenModPaths.Add($relative)) { throw "Duplicate mod path in Packwiz index: $relative" }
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
            $modCount++
        } else {
            if ($relative -notmatch '^mods/[^/]+\.jar$' -or $block -notmatch '(?m)^preserve\s*=\s*true\s*$') {
                throw "Only an explicitly preserved, locally seeded client JAR may omit a downloadable metafile: $relative"
            }
            if (!$seenModPaths.Add($relative)) { throw "Duplicate mod path in Packwiz index: $relative" }
            if ($managedFiles.ContainsKey($relative)) { throw "Duplicate managed client mod path: $relative" }
            $managedFiles[$relative] = $hash.ToLowerInvariant()
            $modCount++
        }
    }
    if ($modCount -lt 1 -or $modCount -gt 512) { throw "Packwiz client mod inventory has an invalid size: $modCount." }
    return [pscustomobject]@{ ModCount = $modCount; ModMetafiles = @((Get-TomlBlocks $indexText) | Where-Object { $_ -match '(?m)^metafile\s*=\s*true\s*$' }).Count; PackTomlSha256 = (Get-Sha256Bytes $packBytes); ManagedFiles = $managedFiles }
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

    foreach ($block in $entries) {
        $relative = Get-TomlString $block 'file'
        $expectedHash = Get-TomlString $block 'hash'
        if ($expectedHash -notmatch '^[0-9a-fA-F]{64}$') { throw "Invalid index hash for $relative" }
        $isMeta = $block -match '(?m)^metafile\s*=\s*true\s*$'
        if ($isMeta) {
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
    return [pscustomobject]@{ ManagedFiles = $managedFiles; PackTomlSha256 = $packTomlSha256; ModCount = $expectedMods.Count }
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

function Test-KxLocalPackStateWithHashes([string]$MinecraftDirectory, [int]$ExpectedModCount) {
    $state = Get-KxManagedFileState $MinecraftDirectory $PackTomlUrl
    if ($state.Files.Count -ne $ExpectedModCount) { return $false }
    foreach ($relative in @($state.Files.Keys)) {
        if ($relative -notmatch '^mods/[^/]+\.jar$') { return $false }
        $path = Get-LocalPath $MinecraftDirectory $relative
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { return $false }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { return $false }
        if ((Get-Sha256File $path) -cne [string]$state.Files[$relative]) { return $false }
    }
    return $true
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
    $managed = Get-KxManagedFileState $root $PackTomlUrl
    $entries = @($fast.files)
    if ($entries.Count -ne $ExpectedModCount -or $managed.Files.Count -ne $ExpectedModCount) { return [pscustomobject]@{ Valid=$false; Reason='managed-file inventory count differs from the signed release' } }
    $seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    foreach ($entry in $entries) {
        $relative = [string]$entry.path
        $hash = [string]$entry.sha256
        $length = 0L
        $ticks = 0L
        if ($relative -notmatch '^mods/[^/]+\.jar$' -or !$seen.Add($relative) -or $hash -notmatch '^[0-9a-f]{64}$' -or
            ![long]::TryParse([string]$entry.length, [ref]$length) -or $length -lt 1 -or
            ![long]::TryParse([string]$entry.lastWriteUtcTicks, [ref]$ticks) -or $ticks -lt 1 -or
            !$managed.Files.ContainsKey($relative) -or [string]$managed.Files[$relative] -cne $hash) {
            return [pscustomobject]@{ Valid=$false; Reason='fast-state receipt does not match managed ownership records' }
        }
        $path = Get-LocalPath $root $relative
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { return [pscustomobject]@{ Valid=$false; Reason="managed mod is missing: $relative" } }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "A managed mod is a reparse point: $relative" }
        if ([long]$item.Length -ne $length -or [long]$item.LastWriteTimeUtc.Ticks -ne $ticks) {
            return [pscustomobject]@{ Valid=$false; Reason="managed mod stat changed: $relative" }
        }
        if ($VerifyHashes -and ((Get-Sha256File $path) -cne $hash)) {
            return [pscustomobject]@{ Valid=$false; Reason="managed mod hash changed: $relative" }
        }
    }
    return [pscustomobject]@{ Valid=$true; Reason='signed release pin, managed ownership and file stats match'; Files=$managed.Files }
}

function Test-KxLastCompleteInstall([string]$MinecraftDirectory) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $pending = Get-LocalPath $root $script:KxPendingUpdateRelativePath
    if (Test-Path -LiteralPath $pending) { return [pscustomobject]@{ Valid=$false; Reason='unfinished update transaction exists' } }
    $fastPath = Get-LocalPath $root $script:KxFastStateRelativePath
    if (Test-Path -LiteralPath $fastPath -PathType Leaf) {
        try {
            $text = Get-Content -LiteralPath $fastPath -Raw -ErrorAction Stop
            Assert-KxJsonNoDuplicateProperties $text
            $state = ConvertFrom-Json -InputObject $text -ErrorAction Stop
            $hash = [string]$state.packTomlSha256
            $count = 0
            if ($state.schemaVersion -ne 1 -or $state.complete -ne $true -or $hash -cnotmatch '^[0-9a-f]{64}$' -or
                ![int]::TryParse([string]$state.modCount,[ref]$count) -or $count -lt 1 -or $count -gt 512) {
                return [pscustomobject]@{ Valid=$false; Reason='last complete-install receipt is malformed' }
            }
            $verified = Test-KxFastState $root $hash $count -VerifyHashes
            if (!$verified.Valid -and $verified.Reason -match 'stat changed') {
                $managed = Get-KxManagedFileState $root $PackTomlUrl
                if ($managed.Files.Count -eq $count -and (Test-KxLocalPackStateWithHashes $root $count)) {
                    Write-KxFastState $root $hash $count $managed.Files
                    $verified = Test-KxFastState $root $hash $count -VerifyHashes
                }
            }
            if (!$verified.Valid) { return $verified }
            return [pscustomobject]@{ Valid=$true; Reason='prior complete installation verified against its own pin and all managed JAR hashes'; Files=$verified.Files; PackTomlSha256=$hash; ModCount=$count }
        } catch { return [pscustomobject]@{ Valid=$false; Reason=('last complete-install receipt cannot be verified: ' + $_.Exception.Message) } }
    }
    if ($script:KxLegacyPackSha256 -ceq '265c3098a0bdc4ac203740448efe7a1119e8fe156426afc73abe65d24203c4d5' -and
        $script:KxLegacyModCount -eq 228 -and (Test-KxLocalPackStateWithHashes $root $script:KxLegacyModCount)) {
        return [pscustomobject]@{ Valid=$true; Reason='legacy complete installation verified against every Packwiz-owned JAR'; Files=(Get-KxManagedFileState $root $PackTomlUrl).Files; PackTomlSha256=$script:KxLegacyPackSha256; ModCount=$script:KxLegacyModCount }
    }
    return [pscustomobject]@{ Valid=$false; Reason='no authenticated complete-install receipt is available' }
}

function Write-KxUpdaterAtomicJson([string]$Path, [object]$Value) {
    $parent = Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    $json = (ConvertTo-Json -InputObject $Value -Depth 100) + "`n"
    Write-KxContentAtomicBytes $Path ([Text.Encoding]::UTF8.GetBytes($json))
}

function Write-KxFastState([string]$MinecraftDirectory, [string]$PackSha256, [int]$ModCount, [hashtable]$ManagedFiles) {
    if ($ManagedFiles.Count -ne $ModCount) { throw 'Cannot mark the installation complete: managed JAR count differs from the signed release.' }
    $files = [Collections.Generic.List[object]]::new()
    foreach ($relative in @($ManagedFiles.Keys | Sort-Object)) {
        if ($relative -notmatch '^mods/[^/]+\.jar$') { throw "Unsafe mod path while writing fast-state receipt: $relative" }
        $path = Get-LocalPath $MinecraftDirectory $relative
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Cannot mark installation complete; required mod is missing: $relative" }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Cannot mark a reparse-point mod as complete: $relative" }
        $files.Add([ordered]@{ path=$relative; sha256=[string]$ManagedFiles[$relative]; length=[long]$item.Length; lastWriteUtcTicks=[long]$item.LastWriteTimeUtc.Ticks })
    }
    $state = [ordered]@{ schemaVersion=1; complete=$true; packTomlSha256=$PackSha256; modCount=$ModCount; files=@($files.ToArray()); verifiedAtUtc=[DateTime]::UtcNow.ToString('o') }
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
    if (!(Test-KxContentManifestSignature $ManifestBytes $SignatureBytes $trustedKey)) { throw 'Updater manifest signature is invalid; refusing to migrate Bootstrap or seed its offline cache.' }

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
        if ($currentHash -cne $script:KxPublishedBootstrapSha256) { Write-Warning 'Bootstrap migration skipped because the installed script is locally customized; its bytes were preserved.'; return $false }
        if (!$script:KxBootstrapManifestCacheReady) { Write-Warning 'Bootstrap migration skipped because no authenticated current release manifest was cached; the existing Bootstrap remains intact.'; return $false }
        $temporary = $path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
        $backup = $path + '.pre-updater-1.0.6.' + [Guid]::NewGuid().ToString('N') + '.bak'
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
    if ($currentHash -cnotin @($script:KxPublishedBootstrapSha256,$script:KxNewBootstrapSha256)) { Write-Warning 'Bootstrap migration skipped because the installed script is locally customized; its bytes were preserved.' }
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
    $modBackups = [Collections.Generic.List[object]]::new()
    $missingOldFiles = [Collections.Generic.List[object]]::new()
    foreach($relative in @($oldPaths | Sort-Object)) {
        $relative = [string]$relative
        $knownHashes = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
        if ($previous.Files.ContainsKey($relative)) { [void]$knownHashes.Add([string]$previous.Files[$relative]) }
        if ($packwizPrevious.ContainsKey($relative)) { [void]$knownHashes.Add([string]$packwizPrevious[$relative]) }
        $source = Get-LocalPath $root $relative
        if (!(Test-Path -LiteralPath $source)) {
            $newHash = if ($CurrentFiles.ContainsKey($relative)) { [string]$CurrentFiles[$relative] } else { '' }
            $missingOldFiles.Add([ordered]@{ path=$relative; currentSha256=$newHash })
            continue
        }
        if (!(Test-Path -LiteralPath $source -PathType Leaf)) { throw "Managed mod path is occupied by a non-file before update: $relative" }
        $sourceItem = Get-Item -LiteralPath $source -Force
        if (($sourceItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Cannot back up a reparse-point mod: $relative" }
        $expectedOldHash = Get-Sha256File $source
        if (!$knownHashes.Contains($expectedOldHash)) { throw "Managed mod changed before the update transaction began: $relative" }
        $backup = Join-Path $transactionRoot ('mods\' + $relative.Substring(5).Replace('/',[IO.Path]::DirectorySeparatorChar))
        [IO.Directory]::CreateDirectory((Split-Path -Parent $backup)) | Out-Null
        [IO.File]::Copy($source,$backup,$false)
        if ((Get-Sha256File $backup) -cne $expectedOldHash) { throw "Could not verify rollback copy for $relative" }
        $modBackups.Add([ordered]@{ path=$relative; sha256=$expectedOldHash; length=[long]$sourceItem.Length; lastWriteUtcTicks=[long]$sourceItem.LastWriteTimeUtc.Ticks; backupRelative=('mods/' + $relative.Substring(5)) })
    }
    $newFiles = [Collections.Generic.List[object]]::new()
    foreach($relative in @($CurrentFiles.Keys)) {
        if ($oldPaths.Contains([string]$relative)) { continue }
        $target = Get-LocalPath $root ([string]$relative)
        if (Test-Path -LiteralPath $target) { throw "New managed target unexpectedly exists before update: $relative" }
        $newHash = [string]$CurrentFiles[$relative]
        if ($newHash -cnotmatch '^[0-9a-f]{64}$') { throw "New managed target has no valid candidate hash: $relative" }
        $newFiles.Add([ordered]@{ path=[string]$relative; sha256=$newHash })
    }
    $stateBackups = [Collections.Generic.List[object]]::new()
    $stateTargets = @('packwiz.json','.kxcraft-packwiz-state.json',$script:KxFastStateRelativePath)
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
    $metadata = [ordered]@{ schemaVersion=1; transactionId=$id; modBackups=@($modBackups.ToArray()); missingOldFiles=@($missingOldFiles.ToArray()); newFiles=@($newFiles.ToArray()); stateBackups=@($stateBackups.ToArray()) }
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
    if (!(Test-Path -LiteralPath $metadataPath -PathType Leaf)) { throw 'Rollback metadata is missing; offline launch is blocked until the update is repaired.' }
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
    foreach($entry in @($metadata.stateBackups)) {
        $relative = [string]$entry.path
        if ($relative -cnotin @('packwiz.json','.kxcraft-packwiz-state.json',$script:KxFastStateRelativePath)) { throw 'Rollback metadata contains an unapproved state path.' }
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
try {
    if ($ExpectedPackSha256 -notmatch '^[0-9a-fA-F]{64}$' -or $ExpectedModCount -lt 1 -or $ExpectedModCount -gt 512) { throw 'Bootstrap supplied invalid signed Packwiz pins.' }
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
        try {
            $script:KxHttpMaxRetriesPerRequest = 0
            $script:KxBootstrapManifestCacheReady = Initialize-KxBootstrapManifestCache $minecraftDirectory $PSScriptRoot
            Write-Output 'KxCraft: se autenticó y almacenó el manifiesto necesario para que el nuevo Bootstrap pueda continuar sin conexión.'
        } catch {
            $cacheSeedFailure = Get-KxHttpFailureClassification $_.Exception
            if (!$cacheSeedFailure.Transient) { throw }
            Write-Warning ('Bootstrap migration deferred because the signed current release manifest could not be cached within the shared network budget: ' + $cacheSeedFailure.Category)
            $script:KxBootstrapManifestCacheReady = $false
        }
    } else {
        # A customized Bootstrap is preserved by Install-KxBootstrapMigration.
        $script:KxBootstrapManifestCacheReady = $true
    }

    $pendingPath = Get-LocalPath $minecraftDirectory $script:KxPendingUpdateRelativePath
    if (Test-Path -LiteralPath $pendingPath) {
        if (!(Restore-KxPackwizTransaction $minecraftDirectory)) { throw 'Interrupted Packwiz update could not be recovered.' }
        Write-Output 'KxCraft: se revirtió una actualización interrumpida y se restauró el último estado completo.'
    }

    $fast = $null
    $packBytes = $null
    $offline = [bool]$UseAuthenticatedOfflineState
    if ($offline) {
        $localVerificationTimer = [Diagnostics.Stopwatch]::StartNew()
        try {
            $fast = Test-KxFastState $minecraftDirectory $ExpectedPackSha256 $ExpectedModCount -VerifyHashes
            if (!$fast.Valid) {
                $lastComplete = Test-KxLastCompleteInstall $minecraftDirectory
                if (!$lastComplete.Valid) { throw "GitHub is unavailable and the last complete installation cannot be trusted: $($lastComplete.Reason). Update when Internet is available." }
                $fast = $lastComplete
                if ([string]$lastComplete.PackTomlSha256 -cne $ExpectedPackSha256 -or [int]$lastComplete.ModCount -ne $ExpectedModCount) {
                    $script:KxLaunchWithoutActivation = $true
                    $script:KxRoutineMode = 'offline-update-fallback'
                    Write-Output 'KxCraft: el manifiesto autenticado más reciente requiere un Packwiz que no está disponible; se conserva la instalación anterior completa.'
                } else { $script:KxRoutineMode = 'offline-fallback' }
            } else { $script:KxRoutineMode = 'offline-fallback' }
        } finally {
            $localVerificationTimer.Stop()
            $script:KxLocalIntegrityVerificationMilliseconds += $localVerificationTimer.Elapsed.TotalMilliseconds
        }
    } else {
        # The Bootstrap's signed release manifest already pins pack.toml. A current, complete local receipt therefore
        # needs no additional pack.toml request; only fetch it when local state proves an update or repair is needed.
        $fast = Test-KxFastState $minecraftDirectory $ExpectedPackSha256 $ExpectedModCount
        if (!$offline -and $fast.Valid) { $script:KxRoutineMode = 'fast-online' }
        if (!$offline -and !$fast.Valid) {
            $canSeedLegacyState = $ExpectedPackSha256 -ceq $script:KxLegacyPackSha256 -and $ExpectedModCount -eq $script:KxLegacyModCount
            $legacyVerified = $false
            if ($canSeedLegacyState) { $legacyVerified = Test-KxLocalPackStateWithHashes $minecraftDirectory $ExpectedModCount }
            if (!$legacyVerified -and $fast.Reason -match 'stat changed') {
                $legacyVerified = Test-KxLocalPackStateWithHashes $minecraftDirectory $ExpectedModCount
            }
            if ($legacyVerified) {
                $managedState = Get-KxManagedFileState $minecraftDirectory $packUri.AbsoluteUri
                Write-KxFastState $minecraftDirectory $ExpectedPackSha256 $ExpectedModCount $managedState.Files
                $fast = Test-KxFastState $minecraftDirectory $ExpectedPackSha256 $ExpectedModCount
                if (!$fast.Valid) { throw 'Could not establish a complete local receipt after verifying all managed mod hashes.' }
                $script:KxRoutineMode = 'fast-legacy-seed'
                Write-Output 'KxCraft: se verificaron una vez los JAR administrados y se registró el estado rápido para próximos inicios.'
            }
        }
        if (!$offline -and !$fast.Valid) {
            try {
                $script:KxHttpMaxRetriesPerRequest = 0
                $packBytes = Get-RemoteBytes -Uri $packUri -Phase 'update.pack-toml'
                if ((Get-Sha256Bytes $packBytes) -cne $ExpectedPackSha256) { throw 'Remote pack.toml does not match the SHA-256 in the signed updater manifest.' }
            } catch {
                $failure = Get-KxHttpFailureClassification $_.Exception
                if (!$failure.Transient) { throw }
                $lastComplete = Test-KxLastCompleteInstall $minecraftDirectory
                if (!$lastComplete.Valid) { throw "A temporary distribution outage occurred and the last complete installation cannot be trusted: $($lastComplete.Reason). Minecraft remains blocked until KxCraft can be checked online." }
                $offline = $true
                $script:KxLaunchWithoutActivation = $true
                $script:KxRoutineMode = 'offline-update-fallback'
                Write-Output ("KxCraft: la actualización no pudo comprobarse por una falla temporal; se conservará la última instalación completa. Causa: {0}." -f $failure.Category)
            }
        }
    }

    if ($offline -or $fast.Valid) {
        if ($offline) {
            $contentState = Get-KxContentState $minecraftDirectory
            if (!$contentState.Exists -or $null -eq $contentState.AuthenticatedManifest) {
                Write-Warning 'Selective config/resource-pack checking was deferred because this installation has no cached signed content manifest; existing personal files were preserved.'
            } else {
                $contentResult = Invoke-KxCraftSelectiveContentUpdate -MinecraftDirectory $minecraftDirectory -ManifestUrl $script:KxContentManifestUrl -TrustedPublicKeyCspBase64 $script:KxContentTrustedPublicKeyCspBase64 -UseAuthenticatedOfflineState
                if ($contentResult) { Write-Output $contentResult }
            }
        } else {
            $contentResult = Invoke-KxCraftSelectiveContentUpdate -MinecraftDirectory $minecraftDirectory -ManifestUrl $script:KxContentManifestUrl -TrustedPublicKeyCspBase64 $script:KxContentTrustedPublicKeyCspBase64
            if ($contentResult) { Write-Output $contentResult }
        }
        [void](Install-KxBootstrapMigration $minecraftDirectory)
        try { Write-KxUpdaterMetrics $minecraftDirectory $script:KxRoutineMode } catch { Write-Warning ('KxCraft metrics could not be saved: ' + $_.Exception.Message) }
        Write-Output 'KxCraft: instalación completa verificada; no se ejecutó Packwiz. Minecraft puede iniciarse.'
        if ($script:KxLaunchWithoutActivation) { exit 11 }
        exit 0
    }

    $script:KxRoutineMode = 'packwiz-update'
    $script:KxHttpDeadlineUtc = $null
    $script:KxHttpMaxRetriesPerRequest = 2
    $script:KxHttpGlobalRetryBudget = 12
    $script:KxHttpRetryDelayMilliseconds = @(1000,2000)
    if ($null -eq $packBytes) { $packBytes = Get-RemoteBytes -Uri $packUri -Phase 'update.pack-toml' }
    if ((Get-Sha256Bytes $packBytes) -cne $ExpectedPackSha256) { throw 'Downloaded pack.toml does not match the signed updater manifest.' }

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
    $transaction = New-KxPackwizTransaction $minecraftDirectory $preflight.ManagedFiles $priorOwnership
    $bootstrapArguments = @('-jar',$packwizBootstrap,'-g','--bootstrap-no-update','--bootstrap-main-jar',$installer,'-s','client',$packUri.AbsoluteUri)
    $script:KxPackwizRunCount++
    $null = Invoke-KxProcessAndCheckExitCode -FilePath (Resolve-KxJavaExecutable $minecraftDirectory $env:INST_JAVA) -Arguments $bootstrapArguments -WorkingDirectory $minecraftDirectory -Description 'Java launcher for Packwiz bootstrap'

    $packAfterBytes = Get-RemoteBytes -Uri $packUri -Phase 'post-packwiz.pack-toml'
    if ((Get-Sha256Bytes $packAfterBytes) -cne $ExpectedPackSha256) { throw 'Packwiz release changed or became unavailable during the update; rollback will be attempted.' }
    foreach ($relative in @($preflight.ManagedFiles.Keys)) {
        $localPath = Get-LocalPath $minecraftDirectory $relative
        if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { throw "Packwiz left required mod missing: $relative" }
        $localItem = Get-Item -LiteralPath $localPath -Force
        if (($localItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Packwiz target became a reparse point: $relative" }
        if ((Get-Sha256File $localPath) -cne [string]$preflight.ManagedFiles[$relative]) { throw "Installed mod failed the verified SHA-256 check: $relative" }
    }
    Update-KxManagedFileState $minecraftDirectory $packUri.AbsoluteUri $preflight.ManagedFiles
    Write-KxFastState $minecraftDirectory $ExpectedPackSha256 $ExpectedModCount $preflight.ManagedFiles

    $contentResult = Invoke-KxCraftSelectiveContentUpdate -MinecraftDirectory $minecraftDirectory -ManifestUrl $script:KxContentManifestUrl -TrustedPublicKeyCspBase64 $script:KxContentTrustedPublicKeyCspBase64
    if ($contentResult) { Write-Output $contentResult }
    [void](Install-KxBootstrapMigration $minecraftDirectory)
    Complete-KxPackwizTransaction $minecraftDirectory $transaction
    $transaction = $null
    try { Write-KxUpdaterMetrics $minecraftDirectory $script:KxRoutineMode } catch { Write-Warning ('KxCraft metrics could not be saved: ' + $_.Exception.Message) }
    Write-Output 'KxCraft mod and signed selective-content checks passed. Packwiz updated only the official mod inventory; Minecraft may start.'
} catch {
    $failureMessage = $_.Exception.Message
    $caughtFailure = Get-KxHttpFailureClassification $_.Exception
    if ($transaction -or (Test-Path -LiteralPath (Get-LocalPath $minecraftDirectory $script:KxPendingUpdateRelativePath))) {
        try {
            if (Restore-KxPackwizTransaction $minecraftDirectory) { Write-Warning 'KxCraft: falló la actualización y se restauró el último inventario completo.' }
        } catch { $failureMessage += ' Automatic rollback could not finish: ' + $_.Exception.Message + '. The transaction marker was kept; offline launch is blocked.' }
    }
    if ($caughtFailure.Transient -and !(Test-Path -LiteralPath (Get-LocalPath $minecraftDirectory $script:KxPendingUpdateRelativePath))) {
        $localVerificationTimer = [Diagnostics.Stopwatch]::StartNew()
        try { $lastComplete = Test-KxLastCompleteInstall $minecraftDirectory }
        finally {
            $localVerificationTimer.Stop()
            $script:KxLocalIntegrityVerificationMilliseconds += $localVerificationTimer.Elapsed.TotalMilliseconds
        }
        if ($lastComplete.Valid) {
            try {
                $contentState = Get-KxContentState $minecraftDirectory
                if ($contentState.Exists -and $null -ne $contentState.AuthenticatedManifest) {
                    $null = Invoke-KxCraftSelectiveContentUpdate -MinecraftDirectory $minecraftDirectory -ManifestUrl $script:KxContentManifestUrl -TrustedPublicKeyCspBase64 $script:KxContentTrustedPublicKeyCspBase64 -UseAuthenticatedOfflineState
                } else { Write-Warning 'Selective config/resource-pack check deferred; the prior local state has no authenticated content manifest cache.' }
                [void](Install-KxBootstrapMigration $minecraftDirectory)
                $script:KxLaunchWithoutActivation = $true
                $script:KxRoutineMode = 'offline-update-fallback'
                try { Write-KxUpdaterMetrics $minecraftDirectory $script:KxRoutineMode } catch { Write-Warning ('KxCraft fallback metrics could not be saved: ' + $_.Exception.Message) }
                Write-Warning ('Temporary distribution failure; launching the last complete installation after verifying every managed JAR hash. ' + $caughtFailure.Category)
                exit 11
            } catch { $failureMessage += ' Authenticated fallback could not be completed: ' + $_.Exception.Message }
        }
    }
    Stop-Launch $failureMessage
}
