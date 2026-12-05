[CmdletBinding()]
param(
    [string]$OutputPath = ''
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$projectRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..\..'))
$sourcePath = Join-Path $projectRoot 'tools\distribution\KxCraft-PrivateSeed-PreLaunch.ps1'
if ([string]::IsNullOrWhiteSpace($OutputPath)) { $OutputPath = Join-Path $PSScriptRoot 'KxCraft-Updater.ps1' }
$sourceText = [IO.File]::ReadAllText($sourcePath)

$replacements = @(
    [pscustomobject]@{
        Name = 'Updater parameter contract'
        Old = @'
param(
    [Parameter(Mandatory = $true)]
    [string]$PackTomlUrl
)
'@
        New = @'
param(
    [Parameter(Mandatory = $true)]
    [string]$PackTomlUrl,
    [Parameter(Mandatory = $true)]
    [string]$MinecraftDirectory,
    [Parameter(Mandatory = $true)]
    [string]$ExpectedPackSha256,
    [Parameter(Mandatory = $true)]
    [int]$ExpectedModCount
)
'@
    },
    [pscustomobject]@{
        Name = 'Packwiz runtime directory'
        Old = @'
$minecraftDirectory = $env:INST_MC_DIR
$javaEnvironmentValue = $env:INST_JAVA
if ([string]::IsNullOrWhiteSpace($minecraftDirectory)) { Stop-Launch 'Prism did not provide INST_MC_DIR.' }
$minecraftDirectory = [IO.Path]::GetFullPath($minecraftDirectory)
'@
        New = @'
$javaEnvironmentValue = $env:INST_JAVA
if ([string]::IsNullOrWhiteSpace($MinecraftDirectory)) { $MinecraftDirectory = $env:INST_MC_DIR }
if ([string]::IsNullOrWhiteSpace($MinecraftDirectory)) { Stop-Launch 'Prism did not provide INST_MC_DIR and the Bootstrap supplied no Minecraft directory.' }
$minecraftDirectory = [IO.Path]::GetFullPath($MinecraftDirectory)
'@
    },
    [pscustomobject]@{
        Name = 'Packwiz runtime asset paths'
        Old = @'
$bootstrap = Join-Path $PSScriptRoot 'packwiz-installer-bootstrap.jar'
$installer = Join-Path $PSScriptRoot 'packwiz-installer.jar'
'@
        New = @'
$bootstrap = Join-Path $minecraftDirectory 'packwiz-installer-bootstrap.jar'
$installer = Join-Path $minecraftDirectory 'packwiz-installer.jar'
'@
    },
    [pscustomobject]@{
        Name = 'Initial seed paths'
        Old = @'
    $seedHelper = Join-Path $PSScriptRoot 'KxCraft-InitialClientState.ps1'
    $seedManifest = Join-Path $PSScriptRoot 'kxcraft-initial-seed\manifest.json'
'@
        New = @'
    $seedHelper = Join-Path $minecraftDirectory 'KxCraft-InitialClientState.ps1'
    $seedManifest = Join-Path $minecraftDirectory 'kxcraft-initial-seed\manifest.json'
'@
    },
    [pscustomobject]@{
        Name = 'Signed manifest pins'
        Old = @'
    $releaseGate = Get-KxCraftReleaseGate $packUri
    $preflight = Test-KxCraftManifestDownloadUris $packUri
'@
    New = @'
    if ($ExpectedPackSha256 -notmatch '^[0-9a-fA-F]{64}$' -or $ExpectedModCount -lt 1 -or $ExpectedModCount -gt 512) { throw 'Bootstrap supplied invalid signed pack pins.' }
    $releaseGate = Get-KxCraftReleaseGate $packUri
    if ($releaseGate.PackTomlSha256 -cne $ExpectedPackSha256.ToLowerInvariant() -or $releaseGate.ModCount -ne $ExpectedModCount) { throw 'Remote Packwiz release does not match the signed updater manifest.' }
    $preflight = Test-KxCraftManifestDownloadUris $packUri
'@
    }
)

foreach ($replacement in $replacements) {
    $count = ([regex]::Matches($sourceText, [regex]::Escape($replacement.Old))).Count
    if ($count -ne 1) { throw "Expected exactly one source block for '$($replacement.Name)'; found $count. No updater was generated." }
    $sourceText = $sourceText.Replace($replacement.Old, $replacement.New)
}

if ($sourceText -notmatch [regex]::Escape('https://francho2002.github.io/kxcraft/pack/KxCraft/pack.toml')) {
    throw 'Generated updater does not pin the permanent KxCraft Packwiz URL.'
}
$retiredChannelTokens = @(('private-' + '3players'), ('managed-' + '3players'))
foreach ($retiredChannel in $retiredChannelTokens) {
    if ($sourceText.Contains($retiredChannel)) { throw 'Generated updater contains a retired channel reference.' }
}
if ($sourceText -match 'packwiz-installer-bootstrap\.jar''\s*\)|Join-Path \$PSScriptRoot ''KxCraft-InitialClientState') {
    throw 'Generated updater still contains a package-relative path.'
}
[IO.Directory]::CreateDirectory((Split-Path -Parent $OutputPath)) | Out-Null
[IO.File]::WriteAllText($OutputPath, $sourceText, (New-Object Text.UTF8Encoding($false)))
Write-Output ('Generated versioned KxCraft Updater: ' + $OutputPath)
Write-Output ('SHA-256: ' + (Get-FileHash -LiteralPath $OutputPath -Algorithm SHA256).Hash.ToLowerInvariant())
