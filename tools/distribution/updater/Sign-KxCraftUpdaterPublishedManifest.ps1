[CmdletBinding()]
param(
    [string]$CandidateRoot = '',
    [string]$ManifestPath = '',
    [string]$SignaturePath = '',
    [string]$PackRoot = '',
    [string]$BundlePath = '',
    [string]$UpdaterPath = '',
    [string]$ManagedFilesPath = '',
    [string]$PublicKeyPath = ''
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Security
Add-Type -AssemblyName System.IO.Compression.FileSystem

if ([string]::IsNullOrWhiteSpace($BundlePath)) { throw 'BundlePath must be supplied explicitly; automatic legacy bundle selection is disabled.' }
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\..'))
if ([string]::IsNullOrWhiteSpace($CandidateRoot)) {
    $activeCandidatePath = Join-Path $projectRoot 'distribution-v1\private-update-manager\active-candidate.json'
    if (!(Test-Path -LiteralPath $activeCandidatePath -PathType Leaf)) { throw 'Active KxCraft candidate pointer is missing.' }
    $activeCandidate = Get-Content -LiteralPath $activeCandidatePath -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop
    $CandidateRoot = [string]$activeCandidate.candidate
}
$CandidateRoot = [IO.Path]::GetFullPath($CandidateRoot)
if ([string]::IsNullOrWhiteSpace($ManifestPath)) { $ManifestPath = Join-Path $CandidateRoot 'site\updater\manifest.json' }
if ([string]::IsNullOrWhiteSpace($SignaturePath)) { $SignaturePath = $ManifestPath -replace '\.json$','.sig' }
if ([string]::IsNullOrWhiteSpace($PackRoot)) { $PackRoot = Join-Path $CandidateRoot 'site\pack\KxCraft' }
if ([string]::IsNullOrWhiteSpace($UpdaterPath)) { $UpdaterPath = Join-Path $projectRoot 'tools\distribution\updater\KxCraft-Updater.ps1' }
if ([string]::IsNullOrWhiteSpace($ManagedFilesPath)) { $ManagedFilesPath = Join-Path $projectRoot 'tools\packwiz\KxCraft-ManagedFiles.ps1' }
if ([string]::IsNullOrWhiteSpace($PublicKeyPath)) { $PublicKeyPath = Join-Path $projectRoot 'tools\distribution\updater\public-key.csp.base64' }

foreach ($path in @($ManifestPath,$PackRoot,$BundlePath,$UpdaterPath,$ManagedFilesPath,$PublicKeyPath)) {
    if (!(Test-Path -LiteralPath $path)) { throw "Required publication input is missing: $path" }
}

function Get-KxFileSha256([string]$Path) {
    return (Get-FileHash -LiteralPath $Path -Algorithm SHA256 -ErrorAction Stop).Hash.ToLowerInvariant()
}
function Test-KxSha256([string]$Value) { return $Value -match '^[0-9a-f]{64}$' }

$manifestBytes = [IO.File]::ReadAllBytes([IO.Path]::GetFullPath($ManifestPath))
$manifest = [Text.UTF8Encoding]::new($false,$true).GetString($manifestBytes) | ConvertFrom-Json -ErrorAction Stop
if ($manifest.schemaVersion -ne 1 -or [string]$manifest.state -cne 'PUBLISHED') { throw 'Published-manifest signer accepts only schema-v1 PUBLISHED manifests.' }
if ([int]$manifest.sequence -lt 1 -or [string]$manifest.updaterVersion -notmatch '^\d+\.\d+\.\d+$' -or [string]$manifest.minimumBootstrapVersion -cne '1.0.0') { throw 'Updater release version or sequence is invalid.' }

$bundleUri = [Uri]([string]$manifest.bundle.url)
if ($bundleUri.Scheme -cne 'https' -or $bundleUri.Host -cne 'raw.githubusercontent.com' -or
    $bundleUri.AbsoluteUri -notmatch ('^https://raw\.githubusercontent\.com/Francho2002/kxcraft/[0-9a-f]{40}/distribution-v1/updater/releases/' + [regex]::Escape([string]$manifest.updaterVersion) + '/KxCraft-Updater\.zip$')) {
    throw 'Published Updater bundle URL must pin the approved file to a full commit SHA in Francho2002/kxcraft.'
}
if (!(Test-KxSha256 ([string]$manifest.bundle.sha256)) -or [long]$manifest.bundle.length -lt 1 -or [long]$manifest.bundle.length -gt 1048576) { throw 'Published bundle length or SHA-256 is invalid.' }

$bundleSha = Get-KxFileSha256 ([IO.Path]::GetFullPath($BundlePath))
if ((Get-Item -LiteralPath $BundlePath).Length -ne [long]$manifest.bundle.length -or $bundleSha -cne [string]$manifest.bundle.sha256) { throw 'Local Updater bundle does not match its manifest pin.' }

$remoteTemp = Join-Path $env:TEMP ('kxcraft-published-updater-' + [guid]::NewGuid().ToString('N') + '.zip')
try {
    Invoke-WebRequest -Uri $bundleUri.AbsoluteUri -OutFile $remoteTemp -UseBasicParsing -TimeoutSec 90 -ErrorAction Stop | Out-Null
    if (!(Test-Path -LiteralPath $remoteTemp -PathType Leaf) -or (Get-Item -LiteralPath $remoteTemp).Length -ne [long]$manifest.bundle.length -or (Get-KxFileSha256 $remoteTemp) -cne [string]$manifest.bundle.sha256) {
        throw 'Remote Updater bundle did not return the exact published bytes.'
    }
} finally {
    Remove-Item -LiteralPath $remoteTemp -Force -ErrorAction SilentlyContinue
}

$packGatePath = Join-Path $PackRoot 'release.json'
$packPath = Join-Path $PackRoot 'pack.toml'
$indexPath = Join-Path $PackRoot 'index.toml'
foreach ($path in @($packGatePath,$packPath,$indexPath)) { if (!(Test-Path -LiteralPath $path -PathType Leaf)) { throw "Published Packwiz file is missing: $path" } }
$packGate = Get-Content -LiteralPath $packGatePath -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop
$packHash = Get-KxFileSha256 $packPath
$indexHash = Get-KxFileSha256 $indexPath
$packText = [IO.File]::ReadAllText($packPath)
$indexHashMatch = [regex]::Match($packText,'(?ms)^\[index\]\s+file\s*=\s*"index\.toml"\s+hash-format\s*=\s*"sha256"\s+hash\s*=\s*"([0-9a-f]{64})"')
$indexText = [IO.File]::ReadAllText($indexPath)
$indexEntryCount = [regex]::Matches($indexText,'(?m)^\[\[files\]\]\s*$').Count
$indexBlocks = @([regex]::Split($indexText,'(?m)^\[\[files\]\]\s*$') | Select-Object -Skip 1)
$indexedModCount = @($indexBlocks | Where-Object { $_ -match '(?m)^metafile\s*=\s*true\s*$' -and $_ -match '(?m)^file\s*=\s*"mods/[^"/]+\.jar\.pw\.toml"\s*$' }).Count
$indexedShaderCount = @($indexBlocks | Where-Object { $_ -match '(?m)^metafile\s*=\s*true\s*$' -and $_ -match '(?m)^file\s*=\s*"shaderpacks/[^"/]+\.zip\.pw\.toml"\s*$' }).Count
if (!$indexHashMatch.Success -or $indexHashMatch.Groups[1].Value -cne $indexHash -or
    $indexEntryCount -ne [int]$packGate.indexEntryCount -or $indexedModCount -ne [int]$packGate.modCount -or
    ($null -ne $packGate.PSObject.Properties['shaderCount'] -and $indexedShaderCount -ne [int]$packGate.shaderCount)) {
    throw 'Packwiz index SHA-256, total entry count, or client-mod count does not match release.json.'
}
if ($packGate.schemaVersion -ne 1 -or [string]$packGate.state -cne 'PUBLISHED' -or [string]$packGate.releaseVersion -notmatch '^\d+\.\d+\.\d+$' -or
    [int]$packGate.modCount -lt 1 -or [int]$packGate.modCount -gt 512 -or [int]$packGate.indexEntryCount -lt [int]$packGate.modCount -or [string]$packGate.packTomlUrl -cne 'https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml' -or
    [string]$packGate.packTomlSha256 -cne $packHash) { throw 'Packwiz release gate is not a valid, hash-consistent published snapshot.' }
$channelProperties = @($manifest.channels.PSObject.Properties | Where-Object { $_.MemberType -eq 'NoteProperty' })
if ($channelProperties.Count -ne 1 -or $channelProperties[0].Name -cne 'KxCraft') { throw 'Signed Updater manifest must contain exactly one KxCraft channel.' }
$channel = $manifest.channels.KxCraft
if ($null -eq $channel -or [string]$channel.packVersion -cne [string]$packGate.releaseVersion -or [string]$channel.packTomlUrl -cne [string]$packGate.packTomlUrl -or
    [string]$channel.packTomlSha256 -cne $packHash -or [int]$channel.modCount -ne [int]$packGate.modCount) { throw 'Signed updater manifest does not pin the published Packwiz release.' }

$expectedFiles = @{
    'KxCraft-Updater.ps1' = @{ path=[IO.Path]::GetFullPath($UpdaterPath); sha256=[string]$manifest.files[0].sha256 }
    'KxCraft-ManagedFiles.ps1' = @{ path=[IO.Path]::GetFullPath($ManagedFilesPath); sha256=[string]$manifest.files[1].sha256 }
}
if (@($manifest.files).Count -ne 2) { throw 'Updater manifest must pin exactly two files.' }
foreach ($entry in $manifest.files) {
    $name = [string]$entry.path
    if (!$expectedFiles.ContainsKey($name) -or !(Test-KxSha256 ([string]$entry.sha256))) { throw "Unexpected Updater component pin: $name" }
    if ([long]$entry.length -ne (Get-Item -LiteralPath $expectedFiles[$name].path).Length -or (Get-KxFileSha256 $expectedFiles[$name].path) -cne [string]$entry.sha256) {
        throw "Updater component does not match the published pin: $name"
    }
}
$bundleArchive = [IO.Compression.ZipFile]::OpenRead([IO.Path]::GetFullPath($BundlePath))
try {
    $bundleNames = @($bundleArchive.Entries | ForEach-Object { [string]$_.FullName })
    if ($bundleNames.Count -ne 2 -or @($bundleNames | Where-Object { $_ -cnotin @('KxCraft-Updater.ps1','KxCraft-ManagedFiles.ps1') }).Count -ne 0) { throw 'Updater bundle must contain exactly the two pinned runtime files.' }
    foreach ($name in @('KxCraft-Updater.ps1','KxCraft-ManagedFiles.ps1')) {
        $entry = @($bundleArchive.Entries | Where-Object { $_.FullName -ceq $name })
        if ($entry.Count -ne 1) { throw "Updater bundle entry is missing or duplicated: $name" }
        $stream = $entry[0].Open()
        $sha = [Security.Cryptography.SHA256]::Create()
        try {
            $bundleEntryHash = ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-','').ToLowerInvariant()
        } finally { $stream.Dispose(); $sha.Dispose() }
        $expected = $expectedFiles[$name]
        if ([long]$entry[0].Length -ne (Get-Item -LiteralPath $expected.path).Length -or $bundleEntryHash -cne (Get-KxFileSha256 $expected.path) -or $bundleEntryHash -cne [string]$expected.sha256) {
            throw "Updater bundle entry differs from the signed component bytes: $name"
        }
    }
} finally { $bundleArchive.Dispose() }

$protectedPath = Join-Path $env:LOCALAPPDATA 'KxCraft\DistributionTrust\updater-signing-key.dpapi'
if (!(Test-Path -LiteralPath $protectedPath -PathType Leaf)) { throw 'DPAPI-protected KxCraft signing key is unavailable for this Windows user.' }
$entropy = [Text.Encoding]::UTF8.GetBytes('KxCraft Distribution V1 signing key, schema 1')
$privateBlob = [Security.Cryptography.ProtectedData]::Unprotect([IO.File]::ReadAllBytes($protectedPath),$entropy,[Security.Cryptography.DataProtectionScope]::CurrentUser)
$signer = New-Object Security.Cryptography.RSACryptoServiceProvider
try {
    $signer.PersistKeyInCsp = $false
    $signer.ImportCspBlob($privateBlob)
    $signature = $signer.SignData($manifestBytes,'SHA256')
} finally {
    [Array]::Clear($privateBlob,0,$privateBlob.Length)
    $signer.Dispose()
}

$publicBlob = [Convert]::FromBase64String((Get-Content -LiteralPath $PublicKeyPath -Raw).Trim())
$verifier = New-Object Security.Cryptography.RSACryptoServiceProvider
try {
    $verifier.PersistKeyInCsp = $false
    $verifier.ImportCspBlob($publicBlob)
    if (!$verifier.VerifyData($manifestBytes,'SHA256',$signature)) { throw 'The generated RSA signature failed local verification.' }
} finally { $verifier.Dispose() }

[IO.File]::WriteAllText([IO.Path]::GetFullPath($SignaturePath),[Convert]::ToBase64String($signature) + "`n",(New-Object Text.UTF8Encoding($false)))
Write-Output ('Published manifest signature verified: ' + [IO.Path]::GetFullPath($SignaturePath))
Write-Output ('Manifest SHA-256: ' + (Get-KxFileSha256 ([IO.Path]::GetFullPath($ManifestPath))))
Write-Output ('Remote bundle SHA-256 verified: ' + $bundleSha)
Write-Output ('Packwiz ' + [string]$packGate.releaseVersion + '/' + [string]$packGate.modCount + '-mod snapshot SHA-256: ' + $packHash)
