[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
param(
    [Parameter(Mandatory = $true)][string]$ManifestPath,
    [Parameter(Mandatory = $true)][string]$SignaturePath,
    [Parameter(Mandatory = $true)][string]$ManagedFilesPath,
    [string]$PayloadRoot = '',
    [string]$PreviousManifestPath = '',
    [string]$PreviousSignaturePath = '',
    [ValidateSet('TestOnly', 'Production')][string]$KeyMode = 'TestOnly',
    [string]$TestOnlyPrivateKeyPath = '',
    [switch]$ProductionSigningApproved,
    [string]$ProductionConfirmation = '',
    [switch]$AllowPublicOutput,
    [switch]$OverwriteSignature
)

# Signs only a local manifest. This script never publishes, commits, or uploads files.
# TestOnly accepts an ephemeral CSP blob outside the checkout. Production uses the
# established CurrentUser DPAPI store and is separately guarded by an explicit phrase.
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Security

function Get-ContentSha256([byte[]]$Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($Bytes))).Replace('-', '').ToLowerInvariant() }
    finally { $sha.Dispose() }
}

function Assert-ExactProperties([object]$Object, [string[]]$Expected, [string]$Label) {
    if ($null -eq $Object -or $Object -isnot [Management.Automation.PSCustomObject]) { throw "$Label must be a JSON object." }
    $actual = @($Object.PSObject.Properties | Where-Object { $_.MemberType -eq 'NoteProperty' } | ForEach-Object { [string]$_.Name })
    if ($actual.Count -ne $Expected.Count -or @($actual | Where-Object { $_ -cnotin $Expected }).Count -gt 0 -or @($Expected | Where-Object { $_ -cnotin $actual }).Count -gt 0) {
        throw "$Label has missing or unexpected properties."
    }
}

function Assert-NoReparsePath([string]$Path, [switch]$MustExist) {
    $full = [IO.Path]::GetFullPath($Path)
    $cursor = [IO.Path]::GetPathRoot($full)
    $relative = $full.Substring($cursor.Length)
    foreach ($part in $relative.Split([char[]]@([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar), [StringSplitOptions]::RemoveEmptyEntries)) {
        $cursor = Join-Path $cursor $part
        if (!(Test-Path -LiteralPath $cursor)) {
            if ($MustExist) { throw "Required signing input is missing: $cursor" }
            break
        }
        $item = Get-Item -LiteralPath $cursor -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Refusing a reparse point in a signing path: $cursor" }
    }
    return $full
}

function Get-ExpectedPayloadPath([string]$Url, [string]$Root) {
    $uri = Assert-KxContentPayloadUri $Url
    $marker = [regex]::Match($uri.AbsolutePath, '^/Francho2002/kxcraft/[0-9a-f]{40}/distribution-v1/updater/content/payloads/(.+)$')
    if (!$marker.Success) { throw 'Payload URL is not within the immutable KxCraft content-payload tree.' }
    $relative = $marker.Groups[1].Value.Replace('/', [IO.Path]::DirectorySeparatorChar)
    $rootFull = [IO.Path]::GetFullPath($Root).TrimEnd([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar)
    $full = [IO.Path]::GetFullPath([IO.Path]::Combine($rootFull, $relative))
    $prefix = $rootFull + [IO.Path]::DirectorySeparatorChar
    if (!$full.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'Payload source escaped PayloadRoot.' }
    return Assert-NoReparsePath $full -MustExist
}

$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\..'))
$manifestFull = Assert-NoReparsePath $ManifestPath -MustExist
$signatureFull = [IO.Path]::GetFullPath($SignaturePath)
$managedFull = Assert-NoReparsePath $ManagedFilesPath -MustExist
if ([StringComparer]::OrdinalIgnoreCase.Equals($manifestFull, $signatureFull)) { throw 'Manifest and signature paths must be different.' }
if (!(Test-Path -LiteralPath $managedFull -PathType Leaf)) { throw 'Managed-files validator must be an existing file.' }
$approvedManagedFilesSha256 = @(
    'c94b62bab5c6f742b9ccac317b75d7b79010d5bd971f98cd3b07afcc9278588e' # previously reviewed content validator
    'a9adf32fd482e6b1a77dfcec484f45bf1d4e95563a2bb74c8ef0f3cc9562e833' # Updater 1.0.7 validator with selective FTB Chunks SNBT support
    '20b590f27fcefa4a0e212998a7882cc1d95a80cf572c9cb968a18a429508466b' # Updater 1.0.7 Hotfix 3 validator: bounded servers.dat migration and approved FTB minimap operations
    '186af2a91c6d6c5c4ae2bafe905c0372a324a3adaf14e66067289383b4731d0e' # Updater 1.0.8 helper pinned by the currently published sequence 35
    '76fabfb5c29351a562c00fd5ff4cdd1abd5fb36ce7255fd04e89b6684797bc65' # Updater 1.0.10 helper: one-time FTB defaults migration and explicit FPS visibility
)
$managedBytes = [IO.File]::ReadAllBytes($managedFull)
$managedHash = [Security.Cryptography.SHA256]::Create()
try { $managedFilesSha256 = ([BitConverter]::ToString($managedHash.ComputeHash($managedBytes))).Replace('-', '').ToLowerInvariant() }
finally { $managedHash.Dispose() }
if ($managedFilesSha256 -cnotin $approvedManagedFilesSha256) {
    throw 'Managed-files validator hash is not in the exact reviewed allowlist; refusing to execute caller-supplied PowerShell.'
}
$managedText = ([Text.UTF8Encoding]::new($false, $true)).GetString($managedBytes)
if ($managedText.Length -gt 0 -and [int][char]$managedText[0] -eq 0xFEFF) { $managedText = $managedText.Substring(1) }

$publicRoots = @(
    [IO.Path]::GetFullPath((Join-Path $projectRoot 'site\updater')),
    [IO.Path]::GetFullPath((Join-Path $projectRoot 'web\public'))
)
$isPublicOutput = $false
foreach ($root in $publicRoots) {
    $rootPrefix = $root.TrimEnd([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
    if ($signatureFull.StartsWith($rootPrefix, [StringComparison]::OrdinalIgnoreCase)) { $isPublicOutput = $true }
}
if ($isPublicOutput -and (!$AllowPublicOutput -or $KeyMode -cne 'Production')) { throw 'Refusing to write a signature into a public site tree without the explicit production safeguards.' }
if ($KeyMode -ceq 'Production') {
    if (!$ProductionSigningApproved -or $ProductionConfirmation -cne 'AUTHORIZE-KXCRAFT-CONTENT-PRODUCTION-SIGNING') { throw 'Production signing requires the explicit approval switch and confirmation phrase.' }
    if (!$AllowPublicOutput) { throw 'Production signing requires explicit AllowPublicOutput to avoid accidental private signing.' }
    if ($OverwriteSignature -and !$ProductionSigningApproved) { throw 'Production signature replacement is not authorized.' }
} else {
    if ([string]::IsNullOrWhiteSpace($TestOnlyPrivateKeyPath)) { throw 'TestOnly mode requires an ephemeral CSP private-key file.' }
    $testKeyFull = Assert-NoReparsePath $TestOnlyPrivateKeyPath -MustExist
    $checkoutPrefix = $projectRoot.TrimEnd([IO.Path]::DirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
    if ($testKeyFull.StartsWith($checkoutPrefix, [StringComparison]::OrdinalIgnoreCase)) { throw 'Ephemeral test private keys must remain outside the KxCraft checkout.' }
    if ($AllowPublicOutput) { throw 'TestOnly mode cannot write into public site trees.' }
}
if ((Test-Path -LiteralPath $signatureFull) -and !$OverwriteSignature) { throw 'Signature output already exists; refusing overwrite without explicit authorization.' }
if (Test-Path -LiteralPath $signatureFull) { [void](Assert-NoReparsePath $signatureFull -MustExist) }

# Load only the exact pinned helper bytes already read and hashed above. Executing this
# in-memory snapshot avoids a path-swap race between verification and dot-sourcing.
. ([System.Management.Automation.ScriptBlock]::Create($managedText))

$manifestInfo = Get-Item -LiteralPath $manifestFull -Force
if ($manifestInfo.Length -lt 2 -or $manifestInfo.Length -gt 1048576) { throw 'Content manifest size must be between 2 bytes and 1 MiB.' }
$manifestBytes = [IO.File]::ReadAllBytes($manifestFull)
$utf8 = [Text.UTF8Encoding]::new($false, $true)
$manifestText = $utf8.GetString($manifestBytes)
if ($manifestBytes.Length -ge 3 -and $manifestBytes[0] -eq 0xEF -and $manifestBytes[1] -eq 0xBB -and $manifestBytes[2] -eq 0xBF) { throw 'Content manifest must be UTF-8 without a BOM.' }
Assert-KxJsonNoDuplicateProperties $manifestText
try { $manifest = ConvertFrom-Json -InputObject $manifestText -ErrorAction Stop }
catch { throw "Content manifest JSON is invalid: $($_.Exception.Message)" }
Assert-ExactProperties $manifest @('schemaVersion', 'state', 'sequence', 'components') 'Manifest'
if (($manifest.schemaVersion -isnot [int] -and $manifest.schemaVersion -isnot [long]) -or $manifest.schemaVersion -ne 1 -or [string]$manifest.state -cne 'PUBLISHED') { throw 'Only schemaVersion 1 manifests in PUBLISHED state can be signed.' }
if (($manifest.sequence -isnot [int] -and $manifest.sequence -isnot [long]) -or $manifest.sequence -lt 1 -or $manifest.sequence -gt 999999999) { throw 'Manifest sequence must be an integer from 1 to 999999999.' }
Assert-ExactProperties $manifest.components @('config', 'resourcepacks') 'Manifest components'

$previousBytes = $null
$previousSignature = $null
$previousManifest = $null
if ([string]::IsNullOrWhiteSpace($PreviousManifestPath) -xor [string]::IsNullOrWhiteSpace($PreviousSignaturePath)) { throw 'PreviousManifestPath and PreviousSignaturePath must be supplied together.' }
if ($manifest.sequence -gt 1 -and [string]::IsNullOrWhiteSpace($PreviousManifestPath)) { throw 'Sequence greater than one requires the authenticated previous manifest and signature.' }
if (![string]::IsNullOrWhiteSpace($PreviousManifestPath)) {
    $previousFull = Assert-NoReparsePath $PreviousManifestPath -MustExist
    $previousSigFull = Assert-NoReparsePath $PreviousSignaturePath -MustExist
    if ((Get-Item -LiteralPath $previousFull -Force).Length -lt 2 -or (Get-Item -LiteralPath $previousFull -Force).Length -gt 1048576) { throw 'Previous manifest size is invalid.' }
    $previousBytes = [IO.File]::ReadAllBytes($previousFull)
    $previousText = $utf8.GetString($previousBytes)
    if ($previousBytes.Length -ge 3 -and $previousBytes[0] -eq 0xEF -and $previousBytes[1] -eq 0xBB -and $previousBytes[2] -eq 0xBF) { throw 'Previous manifest has a UTF-8 BOM.' }
    Assert-KxJsonNoDuplicateProperties $previousText
    $previousManifest = ConvertFrom-Json -InputObject $previousText -ErrorAction Stop
    Assert-ExactProperties $previousManifest @('schemaVersion', 'state', 'sequence', 'components') 'Previous manifest'
    if (($previousManifest.schemaVersion -isnot [int] -and $previousManifest.schemaVersion -isnot [long]) -or $previousManifest.schemaVersion -ne 1 -or [string]$previousManifest.state -cne 'PUBLISHED' -or
        ($previousManifest.sequence -isnot [int] -and $previousManifest.sequence -isnot [long]) -or $previousManifest.sequence -lt 1 -or $previousManifest.sequence -ge $manifest.sequence) { throw 'Previous manifest must be a published schema-v1 manifest with a lower sequence.' }
    Assert-ExactProperties $previousManifest.components @('config', 'resourcepacks') 'Previous manifest components'
    foreach ($componentName in @('config', 'resourcepacks')) {
        $priorComponent = $previousManifest.components.$componentName
        Assert-ExactProperties $priorComponent @('revision', 'entries') "Previous $componentName component"
        if ($priorComponent.revision -isnot [string] -or [string]$priorComponent.revision -cnotmatch '^r(?:0|[1-9][0-9]{0,8})$' -or ($priorComponent.entries -isnot [Array] -and $priorComponent.entries -isnot [Collections.IList])) { throw "Previous $componentName component metadata is invalid." }
        $oldRevision = [int]([string]$priorComponent.revision).TrimStart('r')
        $newRevision = [int]([string]$manifest.components.$componentName.revision).TrimStart('r')
        if ($newRevision -lt $oldRevision) { throw "$componentName revision would move backwards." }
        if ($newRevision -eq $oldRevision -and (Get-KxContentComponentDigest $priorComponent) -cne (Get-KxContentComponentDigest $manifest.components.$componentName)) { throw "$componentName content changed without increasing its revision." }
    }
    $previousSignatureText = [Text.Encoding]::ASCII.GetString([IO.File]::ReadAllBytes($previousSigFull)).Trim()
    if ($previousSignatureText -cnotmatch '^[A-Za-z0-9+/]+=*$' -or $previousSignatureText.Length -gt 24000) { throw 'Previous signature is malformed.' }
    $previousSignature = [Convert]::FromBase64String($previousSignatureText)
}

$seenPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
$totalPayloadBytes = 0L
foreach ($componentName in @('config', 'resourcepacks')) {
    $component = $manifest.components.$componentName
    Assert-ExactProperties $component @('revision', 'entries') "$componentName component"
    if ($component.revision -isnot [string] -or [string]$component.revision -cnotmatch '^r(?:0|[1-9][0-9]{0,8})$') { throw "Invalid $componentName component revision." }
    if ($component.entries -isnot [Array] -and $component.entries -isnot [Collections.IList]) { throw "$componentName entries must be a JSON array." }
    $entries = @($component.entries)
    if ($entries.Count -gt 512) { throw "$componentName has more than 512 entries." }
    if ($entries.Count -gt 0 -and [string]$component.revision -ceq 'r0') { throw "Nonempty $componentName entries require a revision above r0." }
    foreach ($entry in $entries) {
        [void](Assert-KxContentEntry $entry $componentName)
        if (!$seenPaths.Add([string]$entry.path)) { throw "Duplicate managed path across components: $($entry.path)" }
        if ([string]$entry.mode -cin @('replace', 'install-if-missing')) {
            $length = [long]$entry.source.length
            $totalPayloadBytes += $length
            if ($totalPayloadBytes -gt 536870912) { throw 'Total content payload length exceeds 512 MiB.' }
            if ([string]::IsNullOrWhiteSpace($PayloadRoot)) { throw "PayloadRoot is required to verify source bytes for $($entry.path)." }
            $payloadFull = Get-ExpectedPayloadPath ([string]$entry.source.url) $PayloadRoot
            $payloadItem = Get-Item -LiteralPath $payloadFull -Force
            if ($payloadItem.Length -ne $length) { throw "Payload length does not match manifest metadata for $($entry.path)." }
            if ((Get-KxContentSha256File $payloadFull) -cne [string]$entry.source.sha256) { throw "Payload SHA-256 does not match manifest metadata for $($entry.path)." }
        }
    }
}

$rsa = New-Object Security.Cryptography.RSACryptoServiceProvider
$privateBlob = $null
$publicBlob = $null
$signatureBytes = $null
$tempPath = $null
try {
    $rsa.PersistKeyInCsp = $false
    if ($KeyMode -ceq 'TestOnly') {
        $privateBlob = [IO.File]::ReadAllBytes($testKeyFull)
        $rsa.ImportCspBlob($privateBlob)
        $publicBlob = $rsa.ExportCspBlob($false)
    } else {
        $keyPath = Join-Path $env:LOCALAPPDATA 'KxCraft\DistributionTrust\updater-signing-key.dpapi'
        $keyPath = Assert-NoReparsePath $keyPath -MustExist
        $entropy = [Text.Encoding]::UTF8.GetBytes('KxCraft Distribution V1 signing key, schema 1')
        $protected = [IO.File]::ReadAllBytes($keyPath)
        try { $privateBlob = [Security.Cryptography.ProtectedData]::Unprotect($protected, $entropy, [Security.Cryptography.DataProtectionScope]::CurrentUser) }
        finally { [Array]::Clear($protected, 0, $protected.Length); [Array]::Clear($entropy, 0, $entropy.Length) }
        $rsa.ImportCspBlob($privateBlob)
        $publicBlob = $rsa.ExportCspBlob($false)
        $pinnedPath = Join-Path $PSScriptRoot 'public-key.csp.base64'
        $pinned = [Convert]::FromBase64String(([IO.File]::ReadAllText($pinnedPath)).Trim())
        if ([Convert]::ToBase64String($publicBlob) -cne [Convert]::ToBase64String($pinned)) { throw 'DPAPI signing key does not match the Updater-pinned public key.' }
    }
    if ($null -ne $previousBytes -and !$rsa.VerifyData($previousBytes, 'SHA256', $previousSignature)) { throw 'Previous manifest signature is invalid for the selected signing key.' }
    $signatureBytes = $rsa.SignData($manifestBytes, 'SHA256')
    if (!$rsa.VerifyData($manifestBytes, 'SHA256', $signatureBytes)) { throw 'Generated content-manifest signature failed local verification.' }
} finally {
    if ($null -ne $privateBlob) { [Array]::Clear($privateBlob, 0, $privateBlob.Length) }
    $rsa.Dispose()
}

$signatureText = [Text.Encoding]::ASCII.GetBytes(([Convert]::ToBase64String($signatureBytes)) + "`n")
$signatureDirectory = Split-Path -Parent $signatureFull
if (!(Test-Path -LiteralPath $signatureDirectory -PathType Container)) { New-Item -ItemType Directory -Path $signatureDirectory -Force | Out-Null }
[void](Assert-NoReparsePath $signatureDirectory -MustExist)
if (!$PSCmdlet.ShouldProcess($signatureFull, "write verified $KeyMode signature for manifest SHA-256 $(Get-ContentSha256 $manifestBytes)")) { return }
$tempPath = Join-Path $signatureDirectory ('.kxcraft-content-signature-' + [Guid]::NewGuid().ToString('N') + '.tmp')
try {
    [IO.File]::WriteAllBytes($tempPath, $signatureText)
    if ((Test-Path -LiteralPath $signatureFull -PathType Leaf)) { [IO.File]::Replace($tempPath, $signatureFull, $null) }
    else { [IO.File]::Move($tempPath, $signatureFull) }
} finally {
    if ($tempPath -and (Test-Path -LiteralPath $tempPath -PathType Leaf)) { Remove-Item -LiteralPath $tempPath -Force }
    if ($null -ne $signatureBytes) { [Array]::Clear($signatureBytes, 0, $signatureBytes.Length) }
}

$signatureTextCheck = [Text.Encoding]::ASCII.GetString([IO.File]::ReadAllBytes($signatureFull)).Trim()
$signatureCheck = [Convert]::FromBase64String($signatureTextCheck)
$verifier = New-Object Security.Cryptography.RSACryptoServiceProvider
try {
    $verifier.PersistKeyInCsp = $false
    $verifier.ImportCspBlob($publicBlob)
    if (!$verifier.VerifyData($manifestBytes, 'SHA256', $signatureCheck)) { throw 'Signature verification after writing failed.' }
} finally { $verifier.Dispose() }

Write-Output ("PASS: signed exact manifest bytes; mode=$KeyMode sequence=$($manifest.sequence) sha256=$(Get-ContentSha256 $manifestBytes) signatureBytes=$($signatureCheck.Length) output=$signatureFull")
