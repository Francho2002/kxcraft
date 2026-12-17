Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Test-KxJsonHasProperties([object]$Object, [string[]]$Names) {
    if ($null -eq $Object -or $Object -isnot [Management.Automation.PSCustomObject]) { return $false }
    foreach ($name in $Names) {
        if ($null -eq $Object.PSObject.Properties[$name]) { return $false }
    }
    return $true
}

function Get-KxMergeMismatchPolicy([object]$Operation) {
    if ($null -eq $Operation -or $Operation -isnot [Management.Automation.PSCustomObject]) {
        throw 'Merge operation is not a JSON object.'
    }
    $policyProperty = $Operation.PSObject.Properties['onMismatch']
    if ($null -eq $policyProperty) { return 'abort' }
    $policy = [string]$policyProperty.Value
    if ($policy -cnotin @('skip', 'abort')) { throw 'Invalid merge precondition policy.' }
    return $policy
}

function Get-KxManagedFileState([string]$MinecraftDirectory, [string]$PackTomlUrl) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $statePath = Join-Path $root '.kxcraft-packwiz-state.json'
    $files = @{}
    if (!(Test-Path -LiteralPath $statePath)) {
        return [pscustomobject]@{ Path = $statePath; Files = $files }
    }
    if (!(Test-Path -LiteralPath $statePath -PathType Leaf)) { throw 'KxCraft managed-file state is not a regular file; refusing Packwiz update.' }
    $stateItem = Get-Item -LiteralPath $statePath -Force
    if (($stateItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'KxCraft managed-file state is a reparse point; refusing Packwiz update.' }

    try { $state = Get-Content -LiteralPath $statePath -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop }
    catch { throw "KxCraft managed-file state cannot be read; refusing Packwiz update: $($_.Exception.Message)" }
    if (!(Test-KxJsonHasProperties $state @('schemaVersion', 'packTomlUrl', 'files')) -or $state.files -isnot [Array]) {
        throw 'KxCraft managed-file state is missing required JSON properties; refusing Packwiz update.'
    }
    if ($state.schemaVersion -ne 1 -or [string]$state.packTomlUrl -ne $PackTomlUrl) {
        throw 'KxCraft managed-file state is incompatible with this Packwiz URL; preserving it and blocking launch.'
    }
    foreach ($entry in $state.files) {
        if (!(Test-KxJsonHasProperties $entry @('path', 'sha256'))) {
            throw 'KxCraft managed-file state contains a record with missing JSON properties.'
        }
        $relative = [string]$entry.path
        $hash = [string]$entry.sha256
        Test-KxManagedRelativePath $relative
        if ($hash -notmatch '^[0-9a-f]{64}$' -or $files.ContainsKey($relative)) {
            throw 'KxCraft managed-file state contains a malformed or duplicate hash record.'
        }
        $files[$relative] = $hash
    }
    return [pscustomobject]@{ Path = $statePath; Files = $files }
}

function Test-KxManagedRelativePath([string]$RelativePath) {
    if ([string]::IsNullOrWhiteSpace($RelativePath) -or $RelativePath.Contains('\') -or
        [IO.Path]::IsPathRooted($RelativePath) -or $RelativePath -match '(^|/)\.\.(/|$)' -or
        $RelativePath -notmatch '^(?:mods/[^/]+\.jar|shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$') {
        throw "Unsafe managed file path: $RelativePath"
    }
    if ($RelativePath -match '^config/paxi/resourcepacks/(?<filename>[^/]+)$') {
        $filename = [string]$Matches.filename
        $baseName = [IO.Path]::GetFileNameWithoutExtension($filename)
        if ($filename -match '[ .]$' -or $baseName -match '^(?i:CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])$') {
            throw "Unsafe Windows resource-pack filename: $RelativePath"
        }
    }
}

function Assert-KxManagedParentDirectories([string]$MinecraftDirectory, [string]$RelativePath) {
    if ($RelativePath -notmatch '^config/paxi/resourcepacks/[^/]+\.zip$') { return }
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $current = $root
    foreach ($part in @('config','paxi','resourcepacks')) {
        $current = Join-Path $current $part
        if (!(Test-Path -LiteralPath $current)) { continue }
        if (!(Test-Path -LiteralPath $current -PathType Container)) {
            throw "Paxi resource-pack parent is not a directory; refusing to trust or write '$RelativePath'."
        }
        $item = Get-Item -LiteralPath $current -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw "Paxi resource-pack parent is a reparse point; refusing to trust or write '$RelativePath'."
        }
    }
}

function Get-KxManagedFileSha256([string]$Path) {
    $sha = [Security.Cryptography.SHA256]::Create()
    $stream = [IO.File]::OpenRead($Path)
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() }
    finally { $stream.Dispose(); $sha.Dispose() }
}

function Get-KxManagedFileSha512([string]$Path) {
    $sha = [Security.Cryptography.SHA512]::Create()
    $stream = [IO.File]::OpenRead($Path)
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() }
    finally { $stream.Dispose(); $sha.Dispose() }
}

function Get-KxPackwizCachedModState([string]$MinecraftDirectory) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $cachePath = Join-Path $root 'packwiz.json'
    $files = @{}
    if (!(Test-Path -LiteralPath $cachePath -PathType Leaf)) { return $files }

    $cacheItem = Get-Item -LiteralPath $cachePath -Force
    if (($cacheItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
        throw 'Packwiz cache is a reparse point; refusing to trust file ownership before update.'
    }
    try { $cache = Get-Content -LiteralPath $cachePath -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop }
    catch { throw "Could not read Packwiz cached-file ownership before update: $($_.Exception.Message)" }
    if (!(Test-KxJsonHasProperties $cache @('cachedFiles')) -or $null -eq $cache.cachedFiles -or
        $cache.cachedFiles -isnot [Management.Automation.PSCustomObject]) {
        throw 'Packwiz cache has no valid cachedFiles registry; refusing to update without file ownership evidence.'
    }

    foreach ($entryProperty in $cache.cachedFiles.PSObject.Properties) {
        $entry = $entryProperty.Value
        $cacheKey = [string]$entryProperty.Name
        $isMetafile = $cacheKey -match '\.pw\.toml$'
        $expectedRelative = if ($isMetafile) { [regex]::Replace($cacheKey, '\.pw\.toml$', '') } else { $cacheKey }
        $expectedManagedPath = $expectedRelative -match '^(?:mods/[^/]+\.jar|shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$'
        $locationProperty = if ($entry -is [Management.Automation.PSCustomObject]) { $entry.PSObject.Properties['cachedLocation'] } else { $null }
        if ($null -eq $locationProperty) {
            if ($expectedManagedPath) { throw "Packwiz cache is missing cachedLocation for managed entry $cacheKey; refusing to trust ownership." }
            continue
        }
        $relative = [string]$locationProperty.Value
        if ($relative -notmatch '^(?:mods/[^/]+\.jar|shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$') {
            if ($expectedManagedPath) { throw "Packwiz cache path does not match its managed entry $cacheKey; refusing to trust ownership." }
            continue
        }
        Test-KxManagedRelativePath $relative
        Assert-KxManagedParentDirectories $root $relative
        if (!$expectedManagedPath -or $relative -cne $expectedRelative) {
            throw "Packwiz cachedLocation does not match its cache key for $relative; refusing to trust ownership."
        }

        if ($isMetafile) {
            if (!(Test-KxJsonHasProperties $entry @('linkedFileHash')) -or
                !(Test-KxJsonHasProperties $entry.linkedFileHash @('type', 'value'))) {
                throw "Packwiz metafile lacks a valid linkedFileHash for $relative; refusing to trust ownership."
            }
            $hashRecord = $entry.linkedFileHash
        } else {
            if (!(Test-KxJsonHasProperties $entry @('hash')) -or
                !(Test-KxJsonHasProperties $entry.hash @('type', 'value'))) {
                throw "Packwiz direct file lacks a valid hash for $relative; refusing to trust ownership."
            }
            $hashRecord = $entry.hash
        }
        $hashType = [string]$hashRecord.type
        $hash = [string]$hashRecord.value
        if ($hashType -ceq 'sha256' -and $hash -match '^[0-9a-fA-F]{64}$') {
            $hash = $hash.ToLowerInvariant()
        } elseif ($hashType -ceq 'sha512' -and $hash -match '^[0-9a-fA-F]{128}$') {
            $localPath = Join-Path $root ($relative.Replace('/', [IO.Path]::DirectorySeparatorChar))
            if (!(Test-Path -LiteralPath $localPath -PathType Leaf)) { continue }
            $localItem = Get-Item -LiteralPath $localPath -Force
            if (($localItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
                throw "Packwiz SHA-512 cache path is a reparse point; refusing to trust ownership for $relative."
            }
            if ((Get-KxManagedFileSha512 $localPath) -cne $hash.ToLowerInvariant()) {
                throw "Packwiz cached SHA-512 does not match the installed file for $relative; refusing to trust ownership."
            }
            $hash = Get-KxManagedFileSha256 $localPath
        } else {
            throw "Packwiz cache lacks a valid file SHA-256 or SHA-512 for $relative; refusing update."
        }
        if ($files.ContainsKey($relative) -and $files[$relative] -cne $hash) {
            throw "Packwiz cache contains conflicting ownership hashes for $relative."
        }
        $files[$relative] = $hash
    }
    return $files
}

function Assert-KxManagedModsBeforePackwiz([string]$MinecraftDirectory, [string]$PackTomlUrl, [hashtable]$CurrentFiles) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $modsRoot = Join-Path $root 'mods'
    if (Test-Path -LiteralPath $modsRoot) {
        if (!(Test-Path -LiteralPath $modsRoot -PathType Container)) { throw 'The mods path is not a directory; refusing Packwiz update.' }
        $modsItem = Get-Item -LiteralPath $modsRoot -Force
        if (($modsItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw 'The mods directory is a symbolic link or junction; refusing Packwiz update.'
        }
    }

    foreach($directoryName in @('shaderpacks','config')) {
        $directoryPath = Join-Path $root $directoryName
        if (Test-Path -LiteralPath $directoryPath) {
            if (!(Test-Path -LiteralPath $directoryPath -PathType Container) -or ((Get-Item -LiteralPath $directoryPath -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
                throw "The $directoryName path is not a safe directory; refusing Packwiz update."
            }
        }
    }

    $previous = Get-KxManagedFileState $root $PackTomlUrl
    $packwizPrevious = Get-KxPackwizCachedModState $root
    $allPaths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)

    foreach ($relative in @($previous.Files.Keys)) {
        if ([string]$relative -match '^(?:mods/[^/]+\.jar|shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$') { [void]$allPaths.Add([string]$relative) }
    }
    foreach ($relative in @($packwizPrevious.Keys)) { [void]$allPaths.Add([string]$relative) }
    foreach ($relative in @($CurrentFiles.Keys)) {
        Test-KxManagedRelativePath ([string]$relative)
        if ([string]$relative -notmatch '^(?:mods/[^/]+\.jar|shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$') { throw "Unsupported Packwiz managed file path before update: $relative" }
        if ([string]$CurrentFiles[$relative] -notmatch '^[0-9a-f]{64}$') { throw "Invalid current managed SHA-256: $relative" }
        [void]$allPaths.Add([string]$relative)
    }

    foreach ($relative in $allPaths) {
        Assert-KxManagedParentDirectories $root ([string]$relative)
        $path = Join-Path $root ($relative.Replace('/', [IO.Path]::DirectorySeparatorChar))
        if (!(Test-Path -LiteralPath $path)) { continue }
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) {
            throw "A non-file occupies managed Packwiz path '$relative'; preserving it and blocking Packwiz before it can change files."
        }
        $item = Get-Item -LiteralPath $path -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw "A reparse point occupies managed Packwiz path '$relative'; preserving it and blocking Packwiz before it can change files."
        }
        try { $actualHash = Get-KxManagedFileSha256 $path }
        catch { throw "Could not verify '$relative' before Packwiz; preserving it and blocking update. Details: $($_.Exception.Message)" }

        $knownHashes = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
        if ($previous.Files.ContainsKey($relative)) { [void]$knownHashes.Add([string]$previous.Files[$relative]) }
        if ($packwizPrevious.ContainsKey($relative)) { [void]$knownHashes.Add([string]$packwizPrevious[$relative]) }
        $hasCurrent = $CurrentFiles.ContainsKey($relative)
        if ($hasCurrent) { [void]$knownHashes.Add([string]$CurrentFiles[$relative]) }

        if (!$knownHashes.Contains($actualHash)) {
            $replaceableCurrentAsset = ([string]$relative -match '^(?:shaderpacks/[^/]+\.zip|config/kxcraft-official-shader\.txt)$') -and $hasCurrent
            if ($replaceableCurrentAsset) {
                # Packwiz is authoritative for current shader assets and its selector marker.
                # The transaction records the actual prior bytes so a failed replacement can roll back.
                continue
            }
            $unownedAssetTarget = ([string]$relative -match '^(?:shaderpacks/[^/]+\.zip|config/paxi/resourcepacks/[\p{L}\p{N}][\p{L}\p{N} _().+-]{0,170}\.zip)$') -and $hasCurrent -and $actualHash -ceq [string]$CurrentFiles[$relative] -and !$previous.Files.ContainsKey($relative) -and !$packwizPrevious.ContainsKey($relative)
            if ($unownedAssetTarget) {
                # Packwiz has explicit ownership of shader and Paxi resource-pack targets. The transaction layer
                # records a preexisting file only when its bytes match the current signed inventory.
                continue
            }
            if ($hasCurrent -and !$previous.Files.ContainsKey($relative) -and !$packwizPrevious.ContainsKey($relative) -and $actualHash -cne [string]$CurrentFiles[$relative]) {
                throw "Unmanaged or personal file collides with the KxCraft target '$relative'; preserving it and blocking Packwiz."
            }
            throw "Managed file '$relative' was modified since its last verified version; preserving it and blocking Packwiz before overwrite or removal."
        }
    }
    return [pscustomobject]@{ ManagedFiles = $previous.Files; PackwizFiles = $packwizPrevious }
}

function Update-KxManagedFileState([string]$MinecraftDirectory, [string]$PackTomlUrl, [hashtable]$CurrentFiles) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $previous = Get-KxManagedFileState $root $PackTomlUrl
    foreach ($relative in $CurrentFiles.Keys) {
        Test-KxManagedRelativePath ([string]$relative)
        if ([string]$CurrentFiles[$relative] -notmatch '^[0-9a-f]{64}$') { throw "Invalid new managed SHA-256: $relative" }
    }

    foreach ($relative in @($previous.Files.Keys)) {
        if ($CurrentFiles.ContainsKey($relative)) { continue }
        Assert-KxManagedParentDirectories $root ([string]$relative)
        $path = Join-Path $root ($relative.Replace('/', [IO.Path]::DirectorySeparatorChar))
        if (!(Test-Path -LiteralPath $path)) { continue }
        if (!(Test-Path -LiteralPath $path -PathType Leaf)) {
            throw "Obsolete managed path is occupied by a non-file; preserving its ownership record and blocking launch: $relative"
        }
        $attributes = [IO.File]::GetAttributes($path)
        if (($attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            throw "Obsolete managed path is a reparse point; preserving its ownership record and blocking launch: $relative"
        }
        try { $actualHash = Get-KxManagedFileSha256 $path }
        catch {
            $detail = $_.Exception.Message
            throw "Could not verify obsolete managed file '$relative'; its prior ownership record is preserved and launch is blocked so the next attempt can retry. Close any process holding it. Details: $detail"
        }
        if ($actualHash -ne [string]$previous.Files[$relative]) {
            throw "Obsolete managed file was locally changed; preserving it and blocking launch: $relative"
        }
        try {
            Remove-Item -LiteralPath $path -Force -ErrorAction Stop
            if (Test-Path -LiteralPath $path) { throw 'The file still exists after Remove-Item returned.' }
        } catch {
            $detail = $_.Exception.Message
            throw "Could not remove obsolete managed file '$relative'; its prior ownership record is preserved so the next launch can retry. Close any process holding it. Details: $detail"
        }
    }

    $entries = [Collections.Generic.List[object]]::new()
    foreach ($relative in @($CurrentFiles.Keys | Sort-Object)) {
        $entries.Add([ordered]@{ path = [string]$relative; sha256 = [string]$CurrentFiles[$relative] })
    }
    $state = [ordered]@{ schemaVersion = 1; packTomlUrl = $PackTomlUrl; files = @($entries) }
    $json = (ConvertTo-Json -InputObject $state -Depth 8) + "`n"
    $tempPath = $previous.Path + '.' + [Guid]::NewGuid().ToString('N') + '.tmp'
    try {
        [IO.File]::WriteAllText($tempPath, $json, [Text.UTF8Encoding]::new($false))
        if (Test-Path -LiteralPath $previous.Path -PathType Leaf) {
            $backupPath = $tempPath + '.bak'
            [IO.File]::Replace($tempPath, $previous.Path, $backupPath)
            [IO.File]::Delete($backupPath)
        } else {
            [IO.File]::Move($tempPath, $previous.Path)
        }
    } finally {
        if (Test-Path -LiteralPath $tempPath -PathType Leaf) { Remove-Item -LiteralPath $tempPath -Force }
    }
}

# KxCraft Updater selective-content engine.
# This stays separate from Packwiz's mod/shader/Paxi resource-pack asset inventory.

function Get-KxContentSha256Bytes([byte[]]$Bytes) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash($Bytes))).Replace('-', '').ToLowerInvariant() }
    finally { $sha.Dispose() }
}

function Get-KxContentSha256File([string]$Path) {
    $sha = [Security.Cryptography.SHA256]::Create()
    $stream = [IO.File]::OpenRead($Path)
    try { return ([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-', '').ToLowerInvariant() }
    finally { $stream.Dispose(); $sha.Dispose() }
}

function Get-KxContentStrictUtf8([byte[]]$Bytes) {
    $encoding = New-Object Text.UTF8Encoding($false, $true)
    $text = $encoding.GetString($Bytes)
    if ($text.Length -gt 0 -and $text[0] -eq [char]0xFEFF) { $text = $text.Substring(1) }
    return $text
}

function Assert-KxContentManifestUri([string]$Value) {
    $uri = $null
    if (![Uri]::TryCreate($Value, [UriKind]::Absolute, [ref]$uri) -or
        $uri.Scheme -cne 'https' -or $uri.Host -cne 'francho2002.github.io' -or
        $uri.AbsolutePath -cne '/kxcraft/updater/content/manifest.json' -or
        !$uri.IsDefaultPort -or ![string]::IsNullOrEmpty($uri.UserInfo) -or
        ![string]::IsNullOrEmpty($uri.Query) -or ![string]::IsNullOrEmpty($uri.Fragment) -or
        $uri.AbsoluteUri -cne 'https://francho2002.github.io/kxcraft/updater/content/manifest.json') {
        throw 'Selective-content manifest URL is not the pinned KxCraft HTTPS endpoint.'
    }
    return $uri
}

function Assert-KxContentPayloadUri([string]$Value) {
    $uri = $null
    if (![Uri]::TryCreate($Value, [UriKind]::Absolute, [ref]$uri) -or
        $uri.Scheme -cne 'https' -or $uri.Host -cne 'raw.githubusercontent.com' -or
        !$uri.IsDefaultPort -or ![string]::IsNullOrEmpty($uri.UserInfo) -or
        ![string]::IsNullOrEmpty($uri.Query) -or ![string]::IsNullOrEmpty($uri.Fragment) -or
        $uri.AbsolutePath -cnotmatch '^/Francho2002/kxcraft/[0-9a-f]{40}/distribution-v1/updater/content/payloads/[A-Za-z0-9._/-]+$' -or
        $uri.AbsolutePath -cmatch '(^|/)(\.|\.\.)(/|$)|//') {
        throw 'Selective-content payload must use an immutable full-commit KxCraft raw URL.'
    }
    return $uri
}

function New-KxContentTransientTransportException([string]$Message) {
    $exception = [IO.IOException]::new($Message)
    $exception.Data['KxCraftTransientTransport'] = $true
    return $exception
}

function Test-KxContentTransientTransportError([object]$ErrorRecord) {
    try {
        if (Test-KxContentFatalTransportError $ErrorRecord.Exception) { return $false }
        return [bool]$ErrorRecord.Exception.Data['KxCraftTransientTransport']
    } catch { return $false }
}

function Test-KxContentFatalTransportError([Exception]$Exception) {
    $pending = New-Object 'System.Collections.Generic.Stack[System.Exception]'
    if ($Exception) { $pending.Push($Exception) }
    $seen = 0
    while ($pending.Count -gt 0 -and $seen -lt 48) {
        $current = $pending.Pop(); $seen++
        if ($current.InnerException) { $pending.Push($current.InnerException) }
        if ($current -is [AggregateException]) { foreach($inner in $current.InnerExceptions){ if($inner){$pending.Push($inner)} } }
        if ($current -is [Security.Authentication.AuthenticationException] -or $current -is [Security.Cryptography.CryptographicException]) { return $true }
        if ($current -is [Net.WebException] -and $current.Status.ToString() -in @('TrustFailure','SecureChannelFailure')) { return $true }
    }
    return $false
}

function Get-KxContentHttpsBytes([Uri]$Uri, [long]$MaximumBytes, [string]$Description) {
    $script:KxCurrentRemoteContext = [pscustomobject]@{ Stage = $Description; Url = $Uri.AbsoluteUri }
    $timeoutMilliseconds = 30000
    $deadlineVariable = Get-Variable -Name KxHttpDeadlineUtc -Scope Script -ErrorAction SilentlyContinue
    if ($null -ne $deadlineVariable -and $null -ne $deadlineVariable.Value) {
        $remaining = [int][Math]::Floor(($deadlineVariable.Value - [DateTime]::UtcNow).TotalMilliseconds)
        if ($remaining -le 0) { throw (New-KxContentTransientTransportException 'The global routine pre-launch network budget expired.') }
        $timeoutMilliseconds = [Math]::Min($timeoutMilliseconds, $remaining)
    }
    if (!(Get-Variable -Name KxContentHttpRequestCount -Scope Script -ErrorAction SilentlyContinue)) { $script:KxContentHttpRequestCount = 0 }
    if (!(Get-Variable -Name KxContentHttpBytesReceived -Scope Script -ErrorAction SilentlyContinue)) { $script:KxContentHttpBytesReceived = 0L }
    $request = [Net.HttpWebRequest]::Create($Uri)
    $request.Method = 'GET'
    $request.AllowAutoRedirect = $false
    $request.CachePolicy = [Net.Cache.HttpRequestCachePolicy]::new([Net.Cache.HttpRequestCacheLevel]::NoCacheNoStore)
    $request.Timeout = $timeoutMilliseconds
    $request.ReadWriteTimeout = $timeoutMilliseconds
    $request.UserAgent = 'KxCraft-Updater/1.0.8'
    $response = $null
    $stream = $null
    $memory = New-Object IO.MemoryStream
    $receivedBytes = 0L
    $requestTimer = [Diagnostics.Stopwatch]::StartNew()
    try {
        $script:KxContentHttpRequestCount++
        try { $response = $request.GetResponse() }
        catch [Net.WebException] {
            if (Test-KxContentFatalTransportError $_.Exception) { throw }
            if ($_.Exception.Response) {
                $status = [int]$_.Exception.Response.StatusCode
                $_.Exception.Response.Dispose()
                if ($status -ge 300 -and $status -lt 400) { throw "$Description endpoint attempted an HTTP redirect; redirects are not accepted." }
                if ($status -in @(408, 425, 429, 500, 502, 503, 504)) { throw (New-KxContentTransientTransportException "$Description temporarily unavailable (HTTP $status).") }
                throw "$Description download failed with HTTP status $status."
            }
            $transportStatus = [string]$_.Exception.Status
            if ($transportStatus -cin @('NameResolutionFailure', 'ConnectFailure', 'Timeout', 'ConnectionClosed', 'ReceiveFailure', 'SendFailure', 'PipelineFailure', 'KeepAliveFailure', 'ProxyNameResolutionFailure')) {
                throw (New-KxContentTransientTransportException "$Description temporarily unavailable ($transportStatus).")
            }
            throw "$Description download failed: $($_.Exception.Message)"
        }
        if ([int]$response.StatusCode -ne 200) { throw "$Description endpoint returned HTTP $([int]$response.StatusCode)." }
        if ($response.ContentLength -gt $MaximumBytes) { throw "$Description exceeds the allowed size." }
        $stream = $response.GetResponseStream()
        $buffer = New-Object byte[] 65536
        while ($true) {
            if ($null -ne $deadlineVariable -and $null -ne $deadlineVariable.Value) {
                $remaining = [int][Math]::Floor(($deadlineVariable.Value - [DateTime]::UtcNow).TotalMilliseconds)
                if ($remaining -le 0) { throw (New-KxContentTransientTransportException 'The global routine pre-launch network budget expired while reading a response.') }
            }
            # HttpWebRequest.ReadWriteTimeout already bounds each underlying read. Setting
            # ReadTimeout on the response stream throws NotSupportedException on .NET 7+.
            $read = $stream.Read($buffer, 0, $buffer.Length)
            if ($read -le 0) { break }
            if (($memory.Length + $read) -gt $MaximumBytes) { throw "$Description exceeds the allowed size." }
            $memory.Write($buffer, 0, $read)
            $receivedBytes += [long]$read
        }
        $result = $memory.ToArray()
        return ,$result
    } catch [IO.IOException] {
        if (Test-KxContentFatalTransportError $_.Exception) { throw }
        if (Test-KxContentTransientTransportError $_) { throw }
        throw (New-KxContentTransientTransportException "$Description transfer was interrupted.")
    } catch [Net.WebException] {
        if (Test-KxContentFatalTransportError $_.Exception) { throw }
        if ($_.Exception.Status -in @([Net.WebExceptionStatus]::NameResolutionFailure, [Net.WebExceptionStatus]::ConnectFailure, [Net.WebExceptionStatus]::Timeout, [Net.WebExceptionStatus]::ConnectionClosed, [Net.WebExceptionStatus]::ReceiveFailure, [Net.WebExceptionStatus]::SendFailure, [Net.WebExceptionStatus]::PipelineFailure, [Net.WebExceptionStatus]::KeepAliveFailure, [Net.WebExceptionStatus]::ProxyNameResolutionFailure)) {
            throw (New-KxContentTransientTransportException "$Description transfer was interrupted.")
        }
        throw
    } finally {
        $requestTimer.Stop()
        if (!(Get-Variable -Name KxContentHttpWaitMilliseconds -Scope Script -ErrorAction SilentlyContinue)) { $script:KxContentHttpWaitMilliseconds = 0.0 }
        $script:KxContentHttpWaitMilliseconds += $requestTimer.Elapsed.TotalMilliseconds
        $script:KxContentHttpBytesReceived += $receivedBytes
        if ($stream) { $stream.Dispose() }
        if ($response) { $response.Dispose() }
        $memory.Dispose()
    }
}

function Test-KxContentManifestSignature([byte[]]$ManifestBytes, [byte[]]$SignatureBytes, [string]$TrustedPublicKeyCspBase64) {
    $signatureText = [Text.Encoding]::ASCII.GetString($SignatureBytes).Trim()
    $signature = [Convert]::FromBase64String($signatureText)
    $rsa = New-Object Security.Cryptography.RSACryptoServiceProvider
    try {
        $rsa.PersistKeyInCsp = $false
        $rsa.ImportCspBlob([Convert]::FromBase64String($TrustedPublicKeyCspBase64))
        return [bool]$rsa.VerifyData($ManifestBytes, 'SHA256', $signature)
    } finally { $rsa.Dispose() }
}

function Test-KxContentPath([string]$RelativePath, [string]$Component) {
    if ([string]::IsNullOrWhiteSpace($RelativePath) -or $RelativePath.Contains('\') -or [IO.Path]::IsPathRooted($RelativePath)) {
        throw "Unsafe selective-content path: $RelativePath"
    }
    foreach ($character in $RelativePath.ToCharArray()) { if ([char]::IsControl($character)) { throw "Unsafe control character in content path: $RelativePath" } }
    if ($RelativePath -cmatch '(^|/)\.\.?(/|$)' -or $RelativePath -cmatch '//|[:*?"<>|]' -or $RelativePath.EndsWith('/') -or $RelativePath -cmatch '(^|/)[^/]+[ .](?:/|$)') {
        throw "Unsafe selective-content path: $RelativePath"
    }
    $segments = $RelativePath.Split('/')
    $deviceSegments = @($segments | Where-Object { $_ -match '^(CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\.|$)' })
    if ($segments.Count -lt 2 -or $deviceSegments.Count -gt 0) { throw "Unsafe selective-content path: $RelativePath" }
    if ($Component -ceq 'config') {
        if ($RelativePath -cnotmatch '^(config|defaultconfigs)/.+') { throw "Configuration component cannot manage '$RelativePath'." }
    } elseif ($Component -ceq 'resourcepacks') {
        if ($RelativePath -cnotmatch '^resourcepacks/.+\.zip$') { throw "Resource-pack component only manages explicit ZIP files: '$RelativePath'." }
    } else { throw "Unknown selective-content component '$Component'." }
}
function Get-KxContentTargetPath([string]$MinecraftDirectory, [string]$RelativePath, [string]$Component, [switch]$Internal) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    if (!(Test-Path -LiteralPath $root -PathType Container)) { throw 'Minecraft directory does not exist.' }
    $rootItem = Get-Item -LiteralPath $root -Force
    if (($rootItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Minecraft directory is a reparse point; refusing selective updates.' }
    if ($Internal) {
        if ($RelativePath -cnotin @('.kxcraft-content/state.json', '.kxcraft-content/pending.json')) { throw 'Invalid internal selective-content path.' }
    } else { Test-KxContentPath $RelativePath $Component }

    $nativeRelative = $RelativePath.Replace('/', [IO.Path]::DirectorySeparatorChar)
    $path = [IO.Path]::GetFullPath([IO.Path]::Combine($root, $nativeRelative))
    $prefix = $root.TrimEnd([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar) + [IO.Path]::DirectorySeparatorChar
    if (!$path.StartsWith($prefix, [StringComparison]::OrdinalIgnoreCase)) { throw "Selective-content path escaped the Minecraft directory: $RelativePath" }

    $segments = $RelativePath.Split('/')
    $cursor = $root
    for ($i = 0; $i -lt $segments.Count; $i++) {
        $cursor = Join-Path $cursor $segments[$i]
        if (!(Test-Path -LiteralPath $cursor)) { continue }
        $item = Get-Item -LiteralPath $cursor -Force
        if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw "Reparse point in selective-content path: $RelativePath" }
        if ($i -lt ($segments.Count - 1) -and !$item.PSIsContainer) { throw "Non-directory component in selective-content path: $RelativePath" }
        if ($i -eq ($segments.Count - 1) -and $item.PSIsContainer) { throw "Directory occupies selective-content file path: $RelativePath" }
    }
    return $path
}

function Ensure-KxContentParent([string]$MinecraftDirectory, [string]$RelativePath, [string]$Component) {
    Test-KxContentPath $RelativePath $Component
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $parts = $RelativePath.Split('/')
    $cursor = $root
    for ($i = 0; $i -lt ($parts.Count - 1); $i++) {
        $cursor = Join-Path $cursor $parts[$i]
        if (!(Test-Path -LiteralPath $cursor)) { New-Item -ItemType Directory -Path $cursor -ErrorAction Stop | Out-Null }
        $item = Get-Item -LiteralPath $cursor -Force
        if (!$item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw "Unsafe directory in selective-content path: $RelativePath" }
    }
}

function Ensure-KxContentPrivateDirectory([string]$MinecraftDirectory, [string]$RelativePath) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    if ($RelativePath -cnotin @('.kxcraft-content', '.kxcraft-content/backups', '.kxcraft-content/staging') -and $RelativePath -cnotmatch '^\.kxcraft-content/(?:backups|staging)/[0-9a-f]{32}$') { throw 'Invalid private content-state directory.' }
    $cursor = $root
    foreach ($part in $RelativePath.Split('/')) {
        $cursor = Join-Path $cursor $part
        if (!(Test-Path -LiteralPath $cursor)) { New-Item -ItemType Directory -Path $cursor -ErrorAction Stop | Out-Null }
        $item = Get-Item -LiteralPath $cursor -Force
        if (!$item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Private content state directory is unsafe.' }
    }
    return $cursor
}

function Write-KxContentLog([string]$MinecraftDirectory, [string]$Message) {
    $directory = Ensure-KxContentPrivateDirectory $MinecraftDirectory '.kxcraft-content'
    $path = Join-Path $directory 'update.log'
    if (Test-Path -LiteralPath $path) {
        $item = Get-Item -LiteralPath $path -Force
        if ($item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Selective-content log path is unsafe.' }
        if ($item.Length -gt 4194304) {
            $rotated = Join-Path $directory 'update.previous.log'
            if (Test-Path -LiteralPath $rotated) { Remove-Item -LiteralPath $rotated -Force }
            Move-Item -LiteralPath $path -Destination $rotated
        }
    }
    $line = '[' + [DateTime]::UtcNow.ToString('o') + '] ' + $Message + [Environment]::NewLine
    [IO.File]::AppendAllText($path, $line, (New-Object Text.UTF8Encoding($false)))
}

function Write-KxContentFailureLogBestEffort([string]$MinecraftDirectory, [object]$ErrorRecord) {
    try {
        $message = [string]$ErrorRecord.Exception.Message
        $message = [Regex]::Replace($message, '[\r\n\x00-\x1f]+', ' ')
        if ($message.Length -gt 1200) { $message = $message.Substring(0, 1200) }
        Write-KxContentLog $MinecraftDirectory ("FAIL " + $message)
    } catch {
        # Diagnostics must never hide the original update error or weaken the launch gate.
    }
}

function Enter-KxContentUpdateLock([string]$MinecraftDirectory) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $directory = Ensure-KxContentPrivateDirectory $root '.kxcraft-content'
    $lockPath = Join-Path $directory 'update.lock'
    if (Test-Path -LiteralPath $lockPath) {
        $item = Get-Item -LiteralPath $lockPath -Force
        if ($item.PSIsContainer -or (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Selective-content update lock path is unsafe.' }
    }
    try {
        return [IO.File]::Open($lockPath, [IO.FileMode]::OpenOrCreate, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
    } catch [IO.IOException] {
        throw 'Another KxCraft selective-content update is running, or the update lock cannot be acquired.'
    }
}

function Get-KxContentState([string]$MinecraftDirectory) {
    $path = Get-KxContentTargetPath $MinecraftDirectory '.kxcraft-content/state.json' 'config' -Internal
    $files = @{}
    if (!(Test-Path -LiteralPath $path -PathType Leaf)) {
        return [pscustomobject]@{ Path = $path; Exists = $false; Sequence = 0; ManifestSha256 = ''; ConfigRevision = 'r0'; ConfigDigest = ''; ResourcepackRevision = 'r0'; ResourcepackDigest = ''; AuthenticatedManifest = $null; Files = $files }
    }
    if ((Get-Item -LiteralPath $path -Force).Length -gt 4194304) { throw 'Selective-content state exceeds the safe 4 MiB limit.' }
    try {
        $stateText = Get-Content -LiteralPath $path -Raw -ErrorAction Stop
        Assert-KxJsonNoDuplicateProperties $stateText
        $state = ConvertFrom-Json -InputObject $stateText -ErrorAction Stop
    }
    catch { throw "Selective-content state cannot be read safely: $($_.Exception.Message)" }
    if (!(Test-KxJsonHasProperties $state @('schemaVersion', 'sequence', 'manifestSha256', 'config', 'resourcepacks', 'files')) -or
        $state.files -isnot [Array] -or !(Test-KxJsonHasProperties $state.config @('revision', 'digest')) -or !(Test-KxJsonHasProperties $state.resourcepacks @('revision', 'digest')) -or
        $state.schemaVersion -ne 1 -or [int]$state.sequence -lt 1 -or [string]$state.manifestSha256 -cnotmatch '^[0-9a-f]{64}$' -or
        [string]$state.config.revision -cnotmatch '^r(?:0|[1-9][0-9]{0,8})$' -or [string]$state.config.digest -cnotmatch '^[0-9a-f]{64}$' -or
        [string]$state.resourcepacks.revision -cnotmatch '^r(?:0|[1-9][0-9]{0,8})$' -or [string]$state.resourcepacks.digest -cnotmatch '^[0-9a-f]{64}$') { throw 'Selective-content state has an unsupported or malformed schema.' }
    foreach ($entry in @($state.files)) {
        if (!(Test-KxJsonHasProperties $entry @('path', 'component', 'sha256'))) { throw 'Selective-content state contains a record with missing JSON properties.' }
        $relative = [string]$entry.path
        $component = [string]$entry.component
        $hash = [string]$entry.sha256
        Test-KxContentPath $relative $component
        if ($hash -cnotmatch '^[0-9a-f]{64}$' -or $files.ContainsKey($relative)) { throw 'Selective-content state contains a duplicate path or invalid SHA-256.' }
        $files[$relative] = $hash
    }
    $authenticatedManifest = $null
    $authenticatedProperty = $state.PSObject.Properties['authenticatedManifest']
    if ($null -ne $authenticatedProperty) {
        if (!(Test-KxJsonHasProperties $authenticatedProperty.Value @('manifestBase64', 'signatureBase64'))) { throw 'Selective-content authenticated-manifest cache is malformed.' }
        $cache = $authenticatedProperty.Value
        $cacheProperties = @($cache.PSObject.Properties.Name)
        $cachedManifestBase64 = [string]$cache.manifestBase64
        $cachedSignatureBase64 = [string]$cache.signatureBase64
        if ($cacheProperties.Count -ne 2 -or @($cacheProperties | Where-Object { $_ -cnotin @('manifestBase64', 'signatureBase64') }).Count -gt 0 -or
            $cachedManifestBase64 -cnotmatch '^[A-Za-z0-9+/]+=*$' -or $cachedSignatureBase64 -cnotmatch '^[A-Za-z0-9+/]+=*$' -or
            $cachedManifestBase64.Length -gt 1400000 -or $cachedSignatureBase64.Length -gt 24000) { throw 'Selective-content authenticated-manifest cache is malformed.' }
        $authenticatedManifest = [pscustomobject]@{ ManifestBase64=$cachedManifestBase64; SignatureBase64=$cachedSignatureBase64 }
    }
    return [pscustomobject]@{ Path = $path; Exists = $true; Sequence = [int]$state.sequence; ManifestSha256 = [string]$state.manifestSha256; ConfigRevision = [string]$state.config.revision; ConfigDigest = [string]$state.config.digest; ResourcepackRevision = [string]$state.resourcepacks.revision; ResourcepackDigest = [string]$state.resourcepacks.digest; AuthenticatedManifest = $authenticatedManifest; Files = $files }
}

function ConvertTo-KxTomlValue([object]$Value) {
    if ($null -eq $Value) { throw 'TOML merge does not accept null.' }
    if ($Value -is [string]) { return (ConvertTo-Json -InputObject $Value -Compress) }
    if ($Value -is [bool]) { if ($Value) { return 'true' } else { return 'false' } }
    if ($Value -is [byte] -or $Value -is [int16] -or $Value -is [int32] -or $Value -is [int64] -or $Value -is [single] -or $Value -is [double] -or $Value -is [decimal]) { return ([Convert]::ToString($Value, [Globalization.CultureInfo]::InvariantCulture)) }
    if ($Value -is [Array]) {
        $parts = [Collections.Generic.List[string]]::new()
        foreach ($item in $Value) {
            if ($null -eq $item -or $item -is [Array] -or $item -is [Collections.IDictionary] -or $item -is [Management.Automation.PSCustomObject]) { throw 'TOML merge supports flat arrays of scalar values only.' }
            $parts.Add((ConvertTo-KxTomlValue $item))
        }
        return '[' + [string]::Join(', ', $parts) + ']'
    }
    throw 'TOML merge received an unsupported value type.'
}

function Invoke-KxTomlContentMerge([string]$Text, [object[]]$Operations) {
    $lines = [Collections.Generic.List[object]]::new()
    $position = 0
    while ($position -lt $Text.Length) {
        $newlineAt = $Text.IndexOfAny([char[]]@("`r", "`n"), $position)
        if ($newlineAt -lt 0) { $lines.Add([pscustomobject]@{ Core = $Text.Substring($position); Eol = '' }); $position = $Text.Length; break }
        $eol = if ($Text[$newlineAt] -eq "`r" -and ($newlineAt + 1) -lt $Text.Length -and $Text[$newlineAt + 1] -eq "`n") { "`r`n" } else { [string]$Text[$newlineAt] }
        $lines.Add([pscustomobject]@{ Core = $Text.Substring($position, $newlineAt - $position); Eol = $eol })
        $position = $newlineAt + $eol.Length
    }
    if ($Text.Length -eq 0) { throw 'Cannot merge an empty TOML configuration.' }
    $result = [string[]]@($lines | ForEach-Object { $_.Core + $_.Eol })
    foreach ($operation in $Operations) {
        $section = [string]$operation.section
        $key = [string]$operation.key
        if ($key -cnotmatch '^[A-Za-z0-9_-]+$' -or $section -cmatch '[\r\n\[\]]') { throw 'TOML merge requires a valid section and a bare key name.' }
        $currentSection = ''
        $sectionMatches = 0
        $keyMatches = [Collections.Generic.List[int]]::new()
        for ($i = 0; $i -lt $result.Length; $i++) {
            $core = $result[$i].TrimEnd("`r", "`n")
            if ($core -match '^\s*\[\[.*\]\]\s*(?:#.*)?$') { $currentSection = '<<array-table>>'; continue }
            if ($core -match '^\s*\[(?<name>[^\]]+)\]\s*(?:#.*)?$') {
                $currentSection = [string]$Matches.name
                if ($currentSection -ceq $section) { $sectionMatches++ }
                continue
            }
            if ($currentSection -cne $section) { continue }
            if ($core -cmatch ('^(?<prefix>\s*' + [regex]::Escape($key) + '\s*=\s*)(?<rest>.*)$')) { $keyMatches.Add($i) }
        }
        if (($section -eq '' -and $sectionMatches -gt 0) -or $sectionMatches -gt 1 -or ($section -ne '' -and $sectionMatches -ne 1) -or $keyMatches.Count -gt 1) { throw "TOML merge target is ambiguous or its section is missing: [$section] $key" }
        $newValue = ConvertTo-KxTomlValue $operation.value
        if ($keyMatches.Count -eq 0) {
            if ($operation.PSObject.Properties['expected']) {
                if ((Get-KxMergeMismatchPolicy $operation) -ceq 'skip') { continue }
                throw "TOML merge precondition failed for missing [$section] $key; preserving the file."
            }
            $newline = "`r`n"
            foreach ($candidateLine in $result) {
                if ($candidateLine.EndsWith("`r`n")) { $newline = "`r`n"; break }
                if ($candidateLine.EndsWith("`n")) { $newline = "`n"; break }
                if ($candidateLine.EndsWith("`r")) { $newline = "`r"; break }
            }
            $insertAt = $result.Length
            if ($section -eq '') {
                for ($i = 0; $i -lt $result.Length; $i++) {
                    $candidateCore = $result[$i].TrimEnd("`r", "`n")
                    if ($candidateCore -match '^\s*(?:\[\[.*\]\]|\[.*\])\s*(?:#.*)?$') { $insertAt = $i; break }
                }
            }
            if ($section -ne '') {
                for ($i = 0; $i -lt $result.Length; $i++) {
                    $candidateCore = $result[$i].TrimEnd("`r", "`n")
                    if ($candidateCore -cmatch ('^\s*\[' + [regex]::Escape($section) + '\]\s*(?:#.*)?$')) { $insertAt = $i + 1; break }
                }
            }
            if ($insertAt -eq $result.Length -and $result.Length -gt 0 -and !$result[$result.Length - 1].EndsWith("`n") -and !$result[$result.Length - 1].EndsWith("`r")) {
                $result[$result.Length - 1] += $newline
            }
            $rebuilt = [Collections.Generic.List[string]]::new()
            for ($i = 0; $i -lt $result.Length; $i++) {
                if ($i -eq $insertAt) { $rebuilt.Add($key + ' = ' + $newValue + $newline) }
                $rebuilt.Add($result[$i])
            }
            if ($insertAt -eq $result.Length) { $rebuilt.Add($key + ' = ' + $newValue + $newline) }
            $result = $rebuilt.ToArray()
            continue
        }
        $index = $keyMatches[0]
        $line = $result[$index]
        $eol = ''
        if ($line.EndsWith("`r`n")) { $eol = "`r`n"; $line = $line.Substring(0, $line.Length - 2) }
        elseif ($line.EndsWith("`n") -or $line.EndsWith("`r")) { $eol = $line.Substring($line.Length - 1); $line = $line.Substring(0, $line.Length - 1) }
        $match = [regex]::Match($line, ('^(?<prefix>\s*' + [regex]::Escape($key) + '\s*=\s*)(?<rest>.*)$'))
        $rest = $match.Groups['rest'].Value
        $quote = [char]0; $escape = $false; $commentAt = $rest.Length; $depth = 0
        for ($j = 0; $j -lt $rest.Length; $j++) {
            $ch = $rest[$j]
            if ($quote -ne [char]0) {
                if ($quote -eq '"' -and $escape) { $escape = $false; continue }
                if ($quote -eq '"' -and $ch -eq '\') { $escape = $true; continue }
                if ($ch -eq $quote) { $quote = [char]0 }
                continue
            }
            if ($ch -eq '"' -or $ch -eq "'") { $quote = $ch; continue }
            if ($ch -eq '[' -or $ch -eq '{') { $depth++ }
            if ($ch -eq ']' -or $ch -eq '}') { $depth-- }
            if ($depth -lt 0) { throw "Malformed TOML value for [$section] $key." }
            if ($ch -eq '#' -and $depth -eq 0) { $commentAt = $j; break }
        }
        if ($quote -ne [char]0 -or $depth -ne 0) { throw "Multiline or malformed TOML value is unsupported for [$section] $key." }
        $beforeComment = $rest.Substring(0, $commentAt)
        $comment = $rest.Substring($commentAt)
        $oldValue = $beforeComment.Trim()
        if ($operation.PSObject.Properties['expected']) {
            $expectedValue = ConvertTo-KxTomlValue $operation.expected
            if ($oldValue -cne $expectedValue) {
                if ((Get-KxMergeMismatchPolicy $operation) -ceq 'skip') { continue }
                throw "TOML merge precondition failed for [$section] $key; preserving the file."
            }
        }
        if ($oldValue -ceq $newValue) { continue }
        $suffixWhitespace = ''
        if ($beforeComment -match '\s+$') { $suffixWhitespace = $Matches[0] }
        $result[$index] = $match.Groups['prefix'].Value + $newValue + $suffixWhitespace + $comment + $eol
    }
    return [string]::Join('', $result)
}

function Get-KxSnbtLineDepthDelta([string]$Line, [char]$Open, [char]$Close) {
    $depth = 0; $quote = [char]0; $escape = $false
    for ($i = 0; $i -lt $Line.Length; $i++) {
        $ch = $Line[$i]
        if ($quote -ne [char]0) {
            if ($quote -eq '"' -and $escape) { $escape = $false; continue }
            if ($quote -eq '"' -and $ch -eq '\') { $escape = $true; continue }
            if ($ch -eq $quote) { $quote = [char]0 }
            continue
        }
        if ($ch -eq '"' -or $ch -eq "'") { $quote = $ch; continue }
        if ($ch -eq '#') { break }
        if ($ch -eq $Open) { $depth++ }
        elseif ($ch -eq $Close) { $depth-- }
    }
    return $depth
}

function Get-KxSnbtMinimapRange([Collections.Generic.List[object]]$Lines) {
    $starts = [Collections.Generic.List[int]]::new()
    for ($i = 0; $i -lt $Lines.Count; $i++) { if ($Lines[$i].Core -cmatch '^\s*minimap\s*:\s*\{\s*(?:#.*)?$') { $starts.Add($i) } }
    if ($starts.Count -ne 1) { throw 'FTB Chunks minimap compound is missing or ambiguous; preserving the file.' }
    $start = $starts[0]; $depth = 0; $end = -1
    for ($i = $start; $i -lt $Lines.Count; $i++) {
        $depth += Get-KxSnbtLineDepthDelta $Lines[$i].Core ([char]'{') ([char]'}')
        if ($depth -lt 0) { throw 'FTB Chunks minimap compound is malformed; preserving the file.' }
        if ($depth -eq 0) { $end = $i; break }
    }
    if ($end -lt $start) { throw 'FTB Chunks minimap compound is unterminated; preserving the file.' }
    return [pscustomobject]@{ Start = $start; End = $end }
}

function Get-KxSnbtMinimapPropertyIndexes([Collections.Generic.List[object]]$Lines, [int]$Start, [int]$End, [string]$Key) {
    $indexes = [Collections.Generic.List[int]]::new()
    for ($i = $Start + 1; $i -lt $End; $i++) { if ($Lines[$i].Core -cmatch ('^\s*' + [regex]::Escape($Key) + '\s*:')) { $indexes.Add($i) } }
    return ,$indexes.ToArray()
}

function Invoke-KxSnbtContentMerge([string]$Text, [object[]]$Operations) {
    if ([string]::IsNullOrEmpty($Text)) { throw 'Cannot merge an empty SNBT configuration.' }
    if ($Operations.Count -lt 1 -or $Operations.Count -gt 12) { throw 'SNBT merge operation count is invalid.' }
    $lines = [Collections.Generic.List[object]]::new()
    $position = 0
    while ($position -lt $Text.Length) {
        $newlineAt = $Text.IndexOfAny([char[]]@("`r", "`n"), $position)
        if ($newlineAt -lt 0) { $lines.Add([pscustomobject]@{ Core = $Text.Substring($position); Eol = '' }); $position = $Text.Length; break }
        $eol = if ($Text[$newlineAt] -eq "`r" -and ($newlineAt + 1) -lt $Text.Length -and $Text[$newlineAt + 1] -eq "`n") { "`r`n" } else { [string]$Text[$newlineAt] }
        $lines.Add([pscustomobject]@{ Core = $Text.Substring($position, $newlineAt - $position); Eol = $eol })
        $position = $newlineAt + $eol.Length
    }
    $minimap = Get-KxSnbtMinimapRange $lines
    foreach ($operation in $Operations) {
        $op = [string]$operation.op; $key = [string]$operation.key
        if ($op -ceq 'set') {
            if ($key -cnotin @('font_scale', 'minimap.scale') -or !$operation.PSObject.Properties['value']) { throw 'SNBT selective merge permits only FTB Chunks font_scale and minimap.scale updates.' }
            $property = if ($key -ceq 'font_scale') { 'font_scale' } else { 'scale' }
            $newValue = [string]$operation.value
            if ($newValue -cnotmatch '^[+-]?(?:\d+(?:\.\d*)?|\.\d+)[dD]$') { throw "SNBT $key must be a decimal token with the d suffix." }
            $numericValue = 0.0; $numericText = $newValue.Substring(0, $newValue.Length - 1)
            $minimum = if ($property -ceq 'font_scale') { 0.1 } else { 0.25 }
            $maximum = if ($property -ceq 'font_scale') { 5.0 } else { 4.0 }
            if (![double]::TryParse($numericText, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, [ref]$numericValue) -or $numericValue -lt $minimum -or $numericValue -gt $maximum) { throw "SNBT $key is outside the supported FTB Chunks range." }
            $indexes = Get-KxSnbtMinimapPropertyIndexes $lines $minimap.Start $minimap.End $property
            if ($indexes.Count -gt 1) { throw "SNBT $key is duplicated; preserving the file." }
            if ($indexes.Count -eq 1) {
                $index = $indexes[0]; $line = $lines[$index]
                $match = [regex]::Match($line.Core, ('^(?<prefix>\s*' + [regex]::Escape($property) + '\s*:\s*)(?<value>[+-]?(?:\d+(?:\.\d*)?|\.\d+)[dD])(?<suffix>\s*(?:#.*)?)$'))
                if (!$match.Success) { throw "SNBT $key line is malformed; preserving the file." }
                $oldValue = $match.Groups['value'].Value
                if ($operation.PSObject.Properties['expected'] -and $oldValue -cne [string]$operation.expected) { if ((Get-KxMergeMismatchPolicy $operation) -ceq 'skip') { continue }; throw "SNBT $key merge precondition failed; preserving the file." }
                if ($oldValue -cne $newValue) { $line.Core = $match.Groups['prefix'].Value + $newValue + $match.Groups['suffix'].Value }
                continue
            }
            if ($operation.PSObject.Properties['expected']) { if ((Get-KxMergeMismatchPolicy $operation) -ceq 'skip') { continue }; throw "SNBT $key is missing; preserving the file." }
            $anchorText = if ($property -ceq 'font_scale') { '^\s*#\s*Minimap font scaling\b.*$' } else { '^\s*#\s*Scale of minimap\b.*$' }
            $anchors = [Collections.Generic.List[int]]::new()
            for ($i = $minimap.Start + 1; $i -lt $minimap.End; $i++) { if ($lines[$i].Core -cmatch $anchorText) { $anchors.Add($i) } }
            if ($anchors.Count -ne 1) { throw "SNBT $key insertion anchor is missing or ambiguous; preserving the file." }
            $insertAt = $anchors[0] + 1; while ($insertAt -lt $minimap.End -and $lines[$insertAt].Core -match '^\s*(?:#.*)?$') { $insertAt++ }
            $indent = if ($insertAt -lt $lines.Count -and $lines[$insertAt].Core -match '^(?<indent>\s*)') { $Matches.indent } else { "`t" }
            $newline = "`r`n"; foreach ($candidateLine in $lines) { if ($candidateLine.Eol) { $newline = $candidateLine.Eol; break } }
            $lines.Insert($insertAt, [pscustomobject]@{ Core = $indent + $property + ': ' + $newValue; Eol = $newline })
            if ($insertAt -le $minimap.End) { $minimap.End++ }
            continue
        }
        $listValue = if ($operation.PSObject.Properties['value']) { [string]$operation.value } else { '' }
        if ($op -cnotin @('list-add', 'list-remove') -or $key -cnotin @('minimap.info_order', 'minimap.info_hidden') -or !$operation.PSObject.Properties['value'] -or $listValue -cnotin @('ftbchunks:biome', 'ftbchunks:fps')) { throw 'SNBT selective merge permits only the approved FTB Chunks biome and FPS list operations.' }
        $property = if ($key -ceq 'minimap.info_order') { 'info_order' } else { 'info_hidden' }
        $indexes = Get-KxSnbtMinimapPropertyIndexes $lines $minimap.Start $minimap.End $property
        if ($indexes.Count -gt 1) { throw "SNBT $key list is duplicated; preserving the file." }
        if ($indexes.Count -eq 0) { if ($op -ceq 'list-remove') { continue }; throw "SNBT $key list is missing; preserving the file." }
        $listStart = $indexes[0]; $listOpenPattern = '^\s*' + [regex]::Escape($property) + '\s*:\s*\[\s*(?:#.*)?$'
        if ($lines[$listStart].Core -notmatch $listOpenPattern) { throw "SNBT $key list opener is malformed; preserving the file." }
        $depth = 0; $listEnd = -1
        for ($i = $listStart; $i -lt $minimap.End; $i++) { $depth += Get-KxSnbtLineDepthDelta $lines[$i].Core ([char]'[') ([char]']'); if ($depth -lt 0) { throw "SNBT $key list is malformed; preserving the file." }; if ($depth -eq 0) { $listEnd = $i; break } }
        if ($listEnd -le $listStart) { throw "SNBT $key list is unterminated; preserving the file." }
        $items = [Collections.Generic.List[int]]::new(); $itemPattern = '^(?<indent>\s*)"' + [regex]::Escape($listValue) + '"\s*(?<comment>#.*)?$'; $itemTokenPattern = [regex]::Escape($listValue)
        for ($i = $listStart + 1; $i -lt $listEnd; $i++) {
            if ($lines[$i].Core -match $itemTokenPattern) { if ($lines[$i].Core -cmatch $itemPattern) { $items.Add($i) } else { throw "SNBT $key contains an unsupported inline $listValue value; preserving the file." } }
        }
        if ($op -ceq 'list-remove') {
            for ($i = $items.Count - 1; $i -ge 0; $i--) {
                $itemIndex = $items[$i]; $itemMatch = [regex]::Match($lines[$itemIndex].Core,$itemPattern)
                if ($itemMatch.Groups['comment'].Success) { $lines[$itemIndex].Core = $itemMatch.Groups['indent'].Value + $itemMatch.Groups['comment'].Value }
                else { $lines.RemoveAt($itemIndex); if ($itemIndex -lt $listEnd) { $listEnd-- }; if ($itemIndex -lt $minimap.End) { $minimap.End-- } }
            }
            continue
        }
        if ($items.Count -gt 1) { throw "SNBT $key contains duplicate $listValue entries; preserving the file." }
        if ($items.Count -eq 1) { continue }
        $indent = "`t`t"
        for ($i = $listStart + 1; $i -lt $listEnd; $i++) { if ($lines[$i].Core -match '^(?<indent>\s*)"') { $indent = $Matches.indent; break } }
        $newline = if ($lines[$listStart].Eol) { $lines[$listStart].Eol } else { "`r`n" }
        $lines.Insert($listEnd, [pscustomobject]@{ Core = $indent + '"ftbchunks:biome"'; Eol = $newline })
        if ($listEnd -le $minimap.End) { $minimap.End++ }
    }
    $builder = New-Object Text.StringBuilder
    foreach ($line in $lines) { [void]$builder.Append($line.Core); [void]$builder.Append($line.Eol) }
    return $builder.ToString()
}

function ConvertFrom-KxJsonPointer([string]$Pointer) {
    if ([string]::IsNullOrEmpty($Pointer) -or !$Pointer.StartsWith('/')) { throw 'JSON merge requires a non-root JSON Pointer.' }
    $parts = [Collections.Generic.List[string]]::new()
    foreach ($part in $Pointer.Substring(1).Split('/')) {
        if ($part -match '~(?![01])') { throw 'JSON Pointer has an invalid escape.' }
        $parts.Add($part.Replace('~1', '/').Replace('~0', '~'))
    }
    return ,$parts.ToArray()
}

function Skip-KxJsonWhitespace([string]$Text, [ref]$Index) {
    while ($Index.Value -lt $Text.Length -and [char]::IsWhiteSpace($Text[$Index.Value])) { $Index.Value++ }
}

function Read-KxJsonStringToken([string]$Text, [ref]$Index) {
    if ($Index.Value -ge $Text.Length -or $Text[$Index.Value] -ne '"') { throw 'Malformed JSON string token.' }
    $start = $Index.Value
    $Index.Value++
    while ($Index.Value -lt $Text.Length) {
        $ch = $Text[$Index.Value]
        if ($ch -eq '\') {
            $Index.Value += 2
            if ($Index.Value -gt $Text.Length) { throw 'Malformed JSON escape.' }
            continue
        }
        $Index.Value++
        if ($ch -eq '"') { return $Text.Substring($start, $Index.Value - $start) }
    }
    throw 'Unterminated JSON string.'
}

function Read-KxJsonValue([string]$Text, [ref]$Index, [int]$Depth) {
    if ($Depth -gt 100) { throw 'JSON configuration exceeds the supported nesting depth.' }
    Skip-KxJsonWhitespace $Text $Index
    if ($Index.Value -ge $Text.Length) { throw 'Unexpected end of JSON configuration.' }
    $ch = $Text[$Index.Value]
    if ($ch -eq '"') { [void](Read-KxJsonStringToken $Text $Index); return }
    if ($ch -eq '{') {
        $Index.Value++
        Skip-KxJsonWhitespace $Text $Index
        $seen = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
        if ($Index.Value -lt $Text.Length -and $Text[$Index.Value] -eq '}') { $Index.Value++; return }
        while ($Index.Value -lt $Text.Length) {
            Skip-KxJsonWhitespace $Text $Index
            $keyToken = Read-KxJsonStringToken $Text $Index
            try { $key = [string](ConvertFrom-Json -InputObject $keyToken -ErrorAction Stop) } catch { throw 'Malformed JSON object property.' }
            if (!$seen.Add($key)) { throw "Duplicate JSON property '$key' makes selective merge ambiguous." }
            Skip-KxJsonWhitespace $Text $Index
            if ($Index.Value -ge $Text.Length -or $Text[$Index.Value] -ne ':') { throw 'Malformed JSON object separator.' }
            $Index.Value++
            Read-KxJsonValue $Text $Index ($Depth + 1)
            Skip-KxJsonWhitespace $Text $Index
            if ($Index.Value -ge $Text.Length) { throw 'Unterminated JSON object.' }
            if ($Text[$Index.Value] -eq '}') { $Index.Value++; return }
            if ($Text[$Index.Value] -ne ',') { throw 'Malformed JSON object delimiter.' }
            $Index.Value++
        }
        throw 'Unterminated JSON object.'
    }
    if ($ch -eq '[') {
        $Index.Value++
        Skip-KxJsonWhitespace $Text $Index
        if ($Index.Value -lt $Text.Length -and $Text[$Index.Value] -eq ']') { $Index.Value++; return }
        while ($Index.Value -lt $Text.Length) {
            Read-KxJsonValue $Text $Index ($Depth + 1)
            Skip-KxJsonWhitespace $Text $Index
            if ($Index.Value -ge $Text.Length) { throw 'Unterminated JSON array.' }
            if ($Text[$Index.Value] -eq ']') { $Index.Value++; return }
            if ($Text[$Index.Value] -ne ',') { throw 'Malformed JSON array delimiter.' }
            $Index.Value++
        }
        throw 'Unterminated JSON array.'
    }
    $start = $Index.Value
    while ($Index.Value -lt $Text.Length -and $Text[$Index.Value] -notin @(',', ']', '}', ' ', "`t", "`r", "`n")) { $Index.Value++ }
    if ($Index.Value -eq $start) { throw 'Malformed JSON value.' }
}

function Assert-KxJsonNoDuplicateProperties([string]$Text) {
    $index = 0
    Read-KxJsonValue $Text ([ref]$index) 0
    Skip-KxJsonWhitespace $Text ([ref]$index)
    if ($index -ne $Text.Length) { throw 'Trailing data after JSON configuration.' }
}

function ConvertTo-KxJsonComparable([object]$Value) { return (ConvertTo-Json -InputObject $Value -Depth 100 -Compress) }

function Invoke-KxJsonContentMerge([string]$Text, [object[]]$Operations) {
    Assert-KxJsonNoDuplicateProperties $Text
    try { $root = ConvertFrom-Json -InputObject $Text -ErrorAction Stop }
    catch { throw "JSON configuration cannot be parsed; merge aborted: $($_.Exception.Message)" }
    if ($root -isnot [Management.Automation.PSCustomObject]) { throw 'JSON merge supports object-root configurations only.' }
    foreach ($operation in $Operations) {
        $parts = ConvertFrom-KxJsonPointer ([string]$operation.path)
        $parent = $root
        for ($i = 0; $i -lt ($parts.Count - 1); $i++) {
            $token = $parts[$i]
            if ($parent -is [Management.Automation.PSCustomObject]) {
                $matches = @($parent.PSObject.Properties | Where-Object { $_.Name -ceq $token })
                if ($matches.Count -ne 1) { throw "JSON merge path does not resolve uniquely: $($operation.path)" }
                $property = $matches[0]
                $parent = $property.Value
            } elseif ($parent -is [Array]) {
                $arrayIndex = 0
                if (![int]::TryParse($token, [ref]$arrayIndex) -or $arrayIndex -lt 0 -or $arrayIndex -ge $parent.Length) { throw "JSON array index is invalid: $token" }
                $parent = $parent[$arrayIndex]
            } else { throw "JSON merge path traverses a scalar: $($operation.path)" }
        }
        $leaf = $parts[$parts.Count - 1]
        if ($parent -isnot [Management.Automation.PSCustomObject]) { throw 'JSON merge may only set/remove object properties, not array elements.' }
        $matches = @($parent.PSObject.Properties | Where-Object { $_.Name -ceq $leaf })
        if ($matches.Count -ne 1) { throw "JSON merge may only target one existing property: $($operation.path)" }
        $property = $matches[0]
        if ($operation.PSObject.Properties['expected']) {
            if ((ConvertTo-KxJsonComparable $property.Value) -cne (ConvertTo-KxJsonComparable $operation.expected)) {
                if ((Get-KxMergeMismatchPolicy $operation) -ceq 'skip') { continue }
                throw "JSON merge precondition failed at $($operation.path); preserving the file."
            }
        }
        if ([string]$operation.op -ceq 'set') { $property.Value = $operation.value }
        elseif ([string]$operation.op -ceq 'remove') { $parent.PSObject.Properties.Remove($leaf) }
        else { throw 'Unsupported JSON merge operation.' }
    }
    return ((ConvertTo-Json -InputObject $root -Depth 100) + "`n")
}

function Get-KxContentComponentDigest([object]$Component) {
    $canonical = [ordered]@{ revision = [string]$Component.revision; entries = @($Component.entries) }
    $json = ConvertTo-Json -InputObject $canonical -Depth 100 -Compress
    return Get-KxContentSha256Bytes ([Text.Encoding]::UTF8.GetBytes($json))
}

function Assert-KxContentEntry([object]$Entry, [string]$Component) {
    if (!(Test-KxJsonHasProperties $Entry @('path','mode'))) { throw 'Selective-content entry is missing required JSON properties.' }
    $path = [string]$Entry.path
    Test-KxContentPath $path $Component
    $mode = [string]$Entry.mode
    if ($mode -cnotin @('replace', 'merge', 'install-if-missing', 'remove')) { throw "Unsupported selective-content mode '$mode'." }
    $common = @('path', 'mode')
    if ($mode -ceq 'replace' -or $mode -ceq 'install-if-missing') {
        $allowed = @('path', 'mode', 'source')
        if ($Entry.PSObject.Properties.Name | Where-Object { $_ -cnotin $allowed }) { throw "Unexpected field in '$mode' entry for $path." }
        if (!(Test-KxJsonHasProperties $Entry @('source')) -or !(Test-KxJsonHasProperties $Entry.source @('url','length','sha256')) -or @($Entry.source.PSObject.Properties.Name).Count -ne 3 -or
            @($Entry.source.PSObject.Properties.Name | Where-Object { $_ -cnotin @('url', 'length', 'sha256') }).Count -gt 0 -or
            [string]$Entry.source.sha256 -cnotmatch '^[0-9a-f]{64}$' -or [string]$Entry.source.length -cnotmatch '^[1-9][0-9]{0,8}$') { throw "Invalid source metadata for $path." }
        $length = 0L
        if (![long]::TryParse([string]$Entry.source.length, [Globalization.NumberStyles]::None, [Globalization.CultureInfo]::InvariantCulture, [ref]$length) -or $length -lt 1 -or $length -gt 268435456) { throw "Invalid content length for $path." }
        [void](Assert-KxContentPayloadUri ([string]$Entry.source.url))
        return [long]$length
    }
    if ($mode -ceq 'merge') {
        if (!(Test-KxJsonHasProperties $Entry @('format','operations')) -or $Entry.operations -isnot [Array]) { throw "Merge entry is missing required format or operations fields for $path." }
        $allowed = @('path', 'mode', 'format', 'operations')
        if ($Entry.PSObject.Properties.Name | Where-Object { $_ -cnotin $allowed }) { throw "Unexpected field in merge entry for $path." }
        if ([string]$Entry.format -cnotin @('json', 'toml', 'snbt') -or $Component -cne 'config') { throw "Merge is limited to JSON, TOML, or selective SNBT config files: $path." }
        if (([string]$Entry.format -ceq 'json' -and $path -cnotmatch '\.json$') -or ([string]$Entry.format -ceq 'toml' -and $path -cnotmatch '\.toml$') -or ([string]$Entry.format -ceq 'snbt' -and $path -cnotmatch '\.snbt$')) { throw "Merge format does not match target extension: $path." }
        $operations = @($Entry.operations)
        if ($operations.Count -lt 1 -or $operations.Count -gt 256) { throw "Merge operation count is invalid for $path." }
        foreach ($operation in $operations) {
            if ($null -eq $operation -or $operation -isnot [Management.Automation.PSCustomObject]) { throw "Merge operation is not a JSON object for $path." }
            if ([string]$Entry.format -ceq 'toml') {
                $allowedOperation = @('op', 'section', 'key', 'value', 'expected', 'onMismatch')
                if ($operation.PSObject.Properties.Name | Where-Object { $_ -cnotin $allowedOperation }) { throw "Unknown TOML operation field for $path." }
                if (!(Test-KxJsonHasProperties $operation @('op','section','key','value')) -or [string]$operation.op -cne 'set' -or [string]$operation.key -cnotmatch '^[A-Za-z0-9_-]+$') { throw "Malformed TOML operation for $path." }
                if ($operation.PSObject.Properties['section'] -and [string]$operation.section -cmatch '[\r\n\[\]]') { throw "Malformed TOML section for $path." }
            } elseif ([string]$Entry.format -ceq 'snbt') {
                if ($path -cne 'config/ftbchunks-client.snbt') { throw "SNBT selective merge is reserved exclusively for FTB Chunks client configuration: $path." }
                $allowedOperation = @('op', 'key', 'value', 'expected', 'onMismatch')
                if ($operation.PSObject.Properties.Name | Where-Object { $_ -cnotin $allowedOperation }) { throw "Unknown SNBT operation field for $path." }
                if (!(Test-KxJsonHasProperties $operation @('op','key','value'))) { throw "Malformed SNBT operation for $path." }
                $snbtOp = [string]$operation.op; $snbtKey = [string]$operation.key; $snbtValue = [string]$operation.value
                if ($snbtOp -ceq 'set') {
                    if ($snbtKey -cnotin @('font_scale','minimap.scale') -or $snbtValue -cnotmatch '^[+-]?(?:\d+(?:\.\d*)?|\.\d+)[dD]$') { throw "Malformed SNBT scalar operation for $path." }
                    $snbtNumber = 0.0
                    if (![double]::TryParse($snbtValue.Substring(0,$snbtValue.Length - 1),[Globalization.NumberStyles]::Float,[Globalization.CultureInfo]::InvariantCulture,[ref]$snbtNumber)) { throw "Malformed SNBT scalar value for $path." }
                    $minimum = if ($snbtKey -ceq 'font_scale') { 0.1 } else { 0.25 }; $maximum = if ($snbtKey -ceq 'font_scale') { 5.0 } else { 4.0 }
                    if ($snbtNumber -lt $minimum -or $snbtNumber -gt $maximum) { throw "SNBT scalar value is outside the supported range for $path." }
                } elseif ($snbtOp -cin @('list-add','list-remove')) {
                    if ($snbtKey -cnotin @('minimap.info_order','minimap.info_hidden') -or $snbtValue -cnotin @('ftbchunks:biome','ftbchunks:fps')) { throw "Malformed SNBT biome/FPS list operation for $path." }
                } else { throw "Unsupported SNBT operation for $path." }
            } else {
                $allowedOperation = @('op', 'path', 'value', 'expected', 'onMismatch')
                if ($operation.PSObject.Properties.Name | Where-Object { $_ -cnotin $allowedOperation }) { throw "Unknown JSON operation field for $path." }
                if (!(Test-KxJsonHasProperties $operation @('op','path')) -or [string]$operation.op -cnotin @('set', 'remove')) { throw "Unsupported or incomplete JSON operation for $path." }
                [void](ConvertFrom-KxJsonPointer ([string]$operation.path))
                if ([string]$operation.op -ceq 'set' -and !$operation.PSObject.Properties['value']) { throw "JSON set operation has no value for $path." }
                if ([string]$operation.op -ceq 'remove' -and $operation.PSObject.Properties['value']) { throw "JSON remove operation must not include a value for $path." }
            }
            if ($operation.PSObject.Properties['onMismatch'] -and [string]$operation.onMismatch -cnotin @('skip', 'abort')) { throw "Invalid merge precondition policy for $path." }
            if ($operation.PSObject.Properties['onMismatch'] -and !$operation.PSObject.Properties['expected']) { throw "Merge mismatch policy requires an expected value for $path." }
        }
        return 0L
    }
    $allowed = @('path', 'mode', 'previousSha256')
    if ($Entry.PSObject.Properties.Name | Where-Object { $_ -cnotin $allowed }) { throw "Unexpected field in remove entry for $path." }
    if (!(Test-KxJsonHasProperties $Entry @('previousSha256'))) { throw "Remove entry has no prior hash list for $path." }
    $previous = @($Entry.previousSha256)
    if ($previous.Count -lt 1 -or $previous.Count -gt 16) { throw "Remove entry requires known prior hashes for $path." }
    foreach ($hash in $previous) { if ([string]$hash -cnotmatch '^[0-9a-f]{64}$') { throw "Invalid prior hash in remove entry for $path." } }
    if (@($previous | Select-Object -Unique).Count -ne $previous.Count) { throw "Duplicate prior hash in remove entry for $path." }
    return 0L
}

function Write-KxContentAtomicBytes([string]$Path, [byte[]]$Bytes) {
    $directory = Split-Path -Parent $Path
    $temp = Join-Path $directory ('.kxcraft-' + [Guid]::NewGuid().ToString('N') + '.tmp')
    $replacementBackup = Join-Path $directory ('.kxcraft-' + [Guid]::NewGuid().ToString('N') + '.old')
    try {
        [IO.File]::WriteAllBytes($temp, $Bytes)
        if (Test-Path -LiteralPath $Path -PathType Leaf) {
            [IO.File]::Replace($temp, $Path, $replacementBackup)
            if (Test-Path -LiteralPath $replacementBackup -PathType Leaf) { [IO.File]::Delete($replacementBackup) }
        }
        else { [IO.File]::Move($temp, $Path) }
    } finally {
        if (Test-Path -LiteralPath $temp -PathType Leaf) { Remove-Item -LiteralPath $temp -Force }
        if (Test-Path -LiteralPath $replacementBackup -PathType Leaf) { Remove-Item -LiteralPath $replacementBackup -Force }
    }
}

function Write-KxContentAtomicFile([string]$Path, [string]$SourcePath, [string]$ExpectedSha256) {
    if (!(Test-Path -LiteralPath $SourcePath -PathType Leaf) -or (Get-KxContentSha256File $SourcePath) -cne $ExpectedSha256) { throw 'Staged selective-content file is missing or has changed.' }
    $directory = Split-Path -Parent $Path
    $temp = Join-Path $directory ('.kxcraft-' + [Guid]::NewGuid().ToString('N') + '.tmp')
    $replacementBackup = Join-Path $directory ('.kxcraft-' + [Guid]::NewGuid().ToString('N') + '.old')
    try {
        Copy-Item -LiteralPath $SourcePath -Destination $temp
        if ((Get-KxContentSha256File $temp) -cne $ExpectedSha256) { throw 'Temporary selective-content copy failed SHA-256 verification.' }
        if (Test-Path -LiteralPath $Path -PathType Leaf) {
            [IO.File]::Replace($temp, $Path, $replacementBackup)
            if (Test-Path -LiteralPath $replacementBackup -PathType Leaf) { [IO.File]::Delete($replacementBackup) }
        }
        else { [IO.File]::Move($temp, $Path) }
    } finally {
        if (Test-Path -LiteralPath $temp -PathType Leaf) { Remove-Item -LiteralPath $temp -Force }
        if (Test-Path -LiteralPath $replacementBackup -PathType Leaf) { Remove-Item -LiteralPath $replacementBackup -Force }
    }
}

function Write-KxContentJsonAtomic([string]$Path, [object]$Value) {
    $json = (ConvertTo-Json -InputObject $Value -Depth 100) + "`n"
    Write-KxContentAtomicBytes $Path ([Text.Encoding]::UTF8.GetBytes($json))
}

function Assert-KxContentBackupTreeNoReparsePoints([string]$BackupDirectory) {
    $pending = New-Object 'Collections.Generic.Stack[string]'
    $pending.Push([IO.Path]::GetFullPath($BackupDirectory))
    while ($pending.Count -gt 0) {
        $current = $pending.Pop()
        foreach ($item in @(Get-ChildItem -LiteralPath $current -Force -ErrorAction Stop)) {
            if (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
                throw 'Reparse point found inside a backup; backup retention is deferred.'
            }
            if ($item.PSIsContainer) { $pending.Push($item.FullName) }
        }
    }
}

function Invoke-KxContentBackupRetention([string]$MinecraftDirectory, [string]$PreserveTransactionId) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $backupRoot = Ensure-KxContentPrivateDirectory $root '.kxcraft-content/backups'
    $pendingPath = Get-KxContentTargetPath $root '.kxcraft-content/pending.json' 'config' -Internal
    $protected = [Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    if ($PreserveTransactionId -cnotmatch '^[0-9a-f]{32}$') { throw 'Backup-retention transaction id is invalid.' }
    [void]$protected.Add($PreserveTransactionId)
    if (Test-Path -LiteralPath $pendingPath -PathType Leaf) {
        try { $pending = Get-Content -LiteralPath $pendingPath -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop }
        catch { throw 'Pending journal cannot be read; backup retention is deferred.' }
        if ([string]$pending.schema -cne 'kxcraft-content-transaction-v1' -or [string]$pending.transactionId -cnotmatch '^[0-9a-f]{32}$') { throw 'Pending journal is malformed; backup retention is deferred.' }
        [void]$protected.Add([string]$pending.transactionId)
    }
    $directories = @(Get-ChildItem -LiteralPath $backupRoot -Directory -Force -ErrorAction Stop)
    foreach ($directory in $directories) {
        if ($directory.Name -cnotmatch '^[0-9a-f]{32}$' -or (($directory.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'Unexpected backup directory; all backups were left intact.' }
    }
    foreach ($directory in $directories) {
        Assert-KxContentBackupTreeNoReparsePoints $directory.FullName
    }
    $ordered = @($directories | Sort-Object -Property LastWriteTimeUtc -Descending)
    $minimumAge = [DateTime]::UtcNow.AddDays(-90)
    $deleted = 0
    for ($i = 10; $i -lt $ordered.Count; $i++) {
        $directory = $ordered[$i]
        if ($directory.LastWriteTimeUtc -ge $minimumAge -or $protected.Contains($directory.Name)) { continue }
        Remove-Item -LiteralPath $directory.FullName -Recurse -Force -ErrorAction Stop
        $deleted++
    }
    Write-KxContentLog $root ("RETENTION keptAtLeast=10 minimumAgeDays=90 protected=$($protected.Count) deleted=$deleted")
}

function Restore-KxContentPending([string]$MinecraftDirectory, [object]$Journal) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $backupRoot = Join-Path $root ('.kxcraft-content/backups/' + [string]$Journal.transactionId)
    if (!(Test-KxJsonHasProperties $Journal @('schema','transactionId','operations','stateExisted','stateSha256')) -or $Journal.operations -isnot [Array] -or
        [string]$Journal.schema -cne 'kxcraft-content-transaction-v1' -or [string]$Journal.transactionId -cnotmatch '^[0-9a-f]{32}$') { throw 'Pending selective-content journal is malformed.' }
    foreach ($entry in @($Journal.operations | Sort-Object -Property order -Descending)) {
        if (!(Test-KxJsonHasProperties $entry @('order','path','component','existedBefore','originalSha256','targetSha256','backupRelative'))) { throw 'Pending selective-content journal contains an incomplete operation.' }
        $relative = [string]$entry.path
        $component = [string]$entry.component
        $target = Get-KxContentTargetPath $root $relative $component
        $existsBefore = [bool]$entry.existedBefore
        $backup = Join-Path $backupRoot ($relative.Replace('/', [IO.Path]::DirectorySeparatorChar))
        if ($existsBefore) {
            if (!(Test-Path -LiteralPath $backup -PathType Leaf) -or (Get-KxContentSha256File $backup) -cne [string]$entry.originalSha256) { throw "Rollback backup is missing or invalid for $relative." }
            if (Test-Path -LiteralPath $target -PathType Leaf) {
                $actual = Get-KxContentSha256File $target
                if ($actual -cne [string]$entry.originalSha256 -and $actual -cne [string]$entry.targetSha256) { throw "Rollback found an unexpected local edit at $relative; it was preserved." }
                if ($actual -ceq [string]$entry.originalSha256) { continue }
            }
            Ensure-KxContentParent $root $relative $component
            $backupBytes = [IO.File]::ReadAllBytes($backup)
            Write-KxContentAtomicBytes $target $backupBytes
        } elseif (Test-Path -LiteralPath $target -PathType Leaf) {
            $actual = Get-KxContentSha256File $target
            if (![string]::IsNullOrEmpty([string]$entry.targetSha256) -and $actual -cne [string]$entry.targetSha256) { throw "Rollback found an unexpected local file at $relative; it was preserved." }
            Remove-Item -LiteralPath $target -Force
        }
    }
    $statePath = Get-KxContentTargetPath $root '.kxcraft-content/state.json' 'config' -Internal
    if ([bool]$Journal.stateExisted) {
        $stateBackup = Join-Path $backupRoot 'state.json'
        if (!(Test-Path -LiteralPath $stateBackup -PathType Leaf) -or (Get-KxContentSha256File $stateBackup) -cne [string]$Journal.stateSha256) { throw 'Rollback state backup is missing or invalid.' }
        Write-KxContentAtomicBytes $statePath ([IO.File]::ReadAllBytes($stateBackup))
    } elseif (Test-Path -LiteralPath $statePath -PathType Leaf) { Remove-Item -LiteralPath $statePath -Force }
    $pending = Get-KxContentTargetPath $root '.kxcraft-content/pending.json' 'config' -Internal
    if (Test-Path -LiteralPath $pending -PathType Leaf) { Remove-Item -LiteralPath $pending -Force }
}

function Invoke-KxCraftContentManifest([string]$MinecraftDirectory, [object]$Manifest, [string]$ManifestSha256, [byte[]]$AuthenticatedManifestBytes, [byte[]]$AuthenticatedSignatureBytes) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $privateDirectory = Ensure-KxContentPrivateDirectory $root '.kxcraft-content'
    $state = Get-KxContentState $root
    $sequence = 0
    if ($null -eq $Manifest -or $Manifest -isnot [Management.Automation.PSCustomObject]) { throw 'Selective-content manifest is not a JSON object.' }
    $topProperties = @($Manifest.PSObject.Properties.Name)
    if ($topProperties.Count -ne 4 -or @($topProperties | Where-Object { $_ -cnotin @('schemaVersion', 'state', 'sequence', 'components') }).Count -gt 0 -or
        [string]$Manifest.schemaVersion -cne '1' -or [string]$Manifest.state -cne 'PUBLISHED' -or [string]$Manifest.sequence -cnotmatch '^[1-9][0-9]{0,8}$' -or ![int]::TryParse([string]$Manifest.sequence, [Globalization.NumberStyles]::None, [Globalization.CultureInfo]::InvariantCulture, [ref]$sequence) -or $sequence -lt 1) { throw 'Selective-content manifest schema/state/sequence is invalid.' }
    if ($sequence -lt $state.Sequence) { throw 'Selective-content manifest rollback detected.' }
    if ($sequence -eq $state.Sequence -and $state.ManifestSha256 -cne $ManifestSha256) { throw 'Selective-content sequence was reused with different signed bytes.' }
    if ($null -eq $Manifest.components) { throw 'Selective-content manifest is missing its components object.' }
    $componentNames = @($Manifest.components.PSObject.Properties.Name)
    if ($componentNames.Count -ne 2 -or $componentNames -cnotcontains 'config' -or $componentNames -cnotcontains 'resourcepacks') { throw 'Selective-content manifest must contain exactly config and resourcepacks components.' }

    $config = $Manifest.components.config
    $resourcepacks = $Manifest.components.resourcepacks
    foreach ($component in @(@{Name='config';Value=$config}, @{Name='resourcepacks';Value=$resourcepacks})) {
        $name = [string]$component.Name; $value = $component.Value
        if (!(Test-KxJsonHasProperties $value @('revision','entries')) -or $value.entries -isnot [Array] -or @($value.PSObject.Properties.Name).Count -ne 2 -or @($value.PSObject.Properties.Name | Where-Object { $_ -cnotin @('revision', 'entries') }).Count -gt 0) { throw "Unexpected metadata in $name component." }
        $revision = [string]$value.revision
        if ($revision -cnotmatch '^r(?:0|[1-9][0-9]{0,8})$') { throw "Invalid $name revision." }
        $entries = @($value.entries)
        if ($entries.Count -gt 512) { throw "Too many entries in $name component." }
        foreach ($entry in $entries) { [void](Assert-KxContentEntry $entry $name) }
    }
    $paths = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
    foreach ($entry in @($config.entries)) { if (!$paths.Add([string]$entry.path)) { throw 'Duplicate content path in signed manifest.' } }
    foreach ($entry in @($resourcepacks.entries)) { if (!$paths.Add([string]$entry.path)) { throw 'Duplicate content path in signed manifest.' } }
    $configDigest = Get-KxContentComponentDigest $config
    $resourcepackDigest = Get-KxContentComponentDigest $resourcepacks
    $configOldNumber = [int]([string]$state.ConfigRevision).TrimStart('r')
    $configNewNumber = [int]([string]$config.revision).TrimStart('r')
    $resourceOldNumber = [int]([string]$state.ResourcepackRevision).TrimStart('r')
    $resourceNewNumber = [int]([string]$resourcepacks.revision).TrimStart('r')
    if ($configNewNumber -lt $configOldNumber -or $resourceNewNumber -lt $resourceOldNumber) { throw 'Selective-content component revision rollback detected.' }
    if ($configNewNumber -eq $configOldNumber -and $state.ConfigDigest -and $state.ConfigDigest -cne $configDigest) { throw 'Config component content changed without increasing its revision.' }
    if ($resourceNewNumber -eq $resourceOldNumber -and $state.ResourcepackDigest -and $state.ResourcepackDigest -cne $resourcepackDigest) { throw 'Resource-pack component content changed without increasing its revision.' }

    if ($sequence -eq $state.Sequence -and $state.ManifestSha256 -ceq $ManifestSha256) {
        Write-KxContentLog $root ("NOOP already-applied sequence=$sequence manifest=$ManifestSha256")
        Write-Output ("KxCraft selective content unchanged at sequence $sequence; local edits were preserved.")
        return
    }

    $stateFiles = @{}
    foreach ($key in @($state.Files.Keys)) { $stateFiles[[string]$key] = [string]$state.Files[$key] }
    $plan = [Collections.Generic.List[object]]::new()
    $transactionId = [Guid]::NewGuid().ToString('N')
    $stagingDirectory = Ensure-KxContentPrivateDirectory $root ('.kxcraft-content/staging/' + $transactionId)
    $totalDownloadBytes = 0L
    $components = @(@{Name='config';Value=$config}, @{Name='resourcepacks';Value=$resourcepacks})
    foreach ($component in $components) {
        $componentName = [string]$component.Name
        $componentRevision = if ($componentName -ceq 'config') { $configNewNumber } else { $resourceNewNumber }
        $previousRevision = if ($componentName -ceq 'config') { $configOldNumber } else { $resourceOldNumber }
        if ($state.Exists -and $componentRevision -eq $previousRevision) {
            Write-KxContentLog $root ("SKIP-COMPONENT $componentName revision unchanged; local files remain untouched.")
            continue
        }
        foreach ($entry in @($component.Value.entries)) {
            $relative = [string]$entry.path
            $mode = [string]$entry.mode
            $target = Get-KxContentTargetPath $root $relative $componentName
            $exists = Test-Path -LiteralPath $target -PathType Leaf
            $currentHash = ''
            if ($exists) {
                $fileInfo = Get-Item -LiteralPath $target -Force
                $maxExisting = if ($componentName -ceq 'config') { 16777216L } else { 536870912L }
                if ($fileInfo.Length -gt $maxExisting) { throw "Existing selective-content target exceeds the size limit: $relative." }
                $currentHash = Get-KxContentSha256File $target
            }
            $action = 'skip'; $desiredBytes = $null; $desiredPath = ''; $targetHash = $currentHash; $reason = ''

            if ($mode -ceq 'replace' -or $mode -ceq 'install-if-missing') {
                $sourceHash = [string]$entry.source.sha256
                if ($mode -ceq 'install-if-missing' -and $exists) { $reason = 'present; preserved by install-if-missing' }
                elseif ($exists -and $currentHash -ceq $sourceHash) { $reason = 'already current'; $stateFiles[$relative] = $sourceHash }
                else {
                    $payloadUri = Assert-KxContentPayloadUri ([string]$entry.source.url)
                    $length = [long]$entry.source.length
                    $totalDownloadBytes += $length
                    if ($totalDownloadBytes -gt 536870912) { throw 'Selective-content update exceeds the 512 MiB total download limit.' }
                    $bytes = Get-KxContentHttpsBytes $payloadUri $length "Payload $relative"
                    if ($bytes.Length -ne $length -or (Get-KxContentSha256Bytes $bytes) -cne $sourceHash) { throw "Payload integrity check failed for $relative." }
                    $desiredPath = Join-Path $stagingDirectory ([Guid]::NewGuid().ToString('N') + '.bin')
                    [IO.File]::WriteAllBytes($desiredPath, $bytes)
                    $targetHash = $sourceHash; $action = 'write'; $reason = $mode
                    $stateFiles[$relative] = $sourceHash
                }
            } elseif ($mode -ceq 'merge') {
                if (!$exists) { $reason = 'target absent; config merge skipped' }
                else {
                    $text = Get-KxContentStrictUtf8 ([IO.File]::ReadAllBytes($target))
                    if ([string]$entry.format -ceq 'toml') { $merged = Invoke-KxTomlContentMerge $text @($entry.operations) }
                    elseif ([string]$entry.format -ceq 'snbt') { $merged = Invoke-KxSnbtContentMerge $text @($entry.operations) }
                    else { $merged = Invoke-KxJsonContentMerge $text @($entry.operations) }
                    $desiredBytes = (New-Object Text.UTF8Encoding($false)).GetBytes($merged)
                    $targetHash = Get-KxContentSha256Bytes $desiredBytes
                    if ($targetHash -ceq $currentHash) { $desiredBytes = $null; $reason = 'merge values already current' }
                    else { $action = 'write'; $reason = 'merge'; $stateFiles[$relative] = $targetHash }
                }
            } else {
                if (!$exists) { $reason = 'already absent'; [void]$stateFiles.Remove($relative) }
                elseif (@($entry.previousSha256) -cnotcontains $currentHash) { $reason = 'local hash is not an authorized prior version; preserved' }
                else { $action = 'remove'; $targetHash = ''; $reason = 'authorized removal'; [void]$stateFiles.Remove($relative) }
            }
            if ($action -cne 'skip') {
                $plan.Add([pscustomobject]@{ Path=$relative; Component=$componentName; Target=$target; Action=$action; ExistedBefore=$exists; OriginalSha256=$currentHash; TargetSha256=$targetHash; DesiredBytes=$desiredBytes; DesiredPath=$desiredPath; Reason=$reason })
            } else { Write-KxContentLog $root ("SKIP $relative ($reason)") }
        }
    }

    $newStateFiles = [Collections.Generic.List[object]]::new()
    foreach ($path in @($stateFiles.Keys | Sort-Object)) {
        $componentName = if ([string]$path -like 'resourcepacks/*') { 'resourcepacks' } else { 'config' }
        $newStateFiles.Add([ordered]@{ path=[string]$path; component=$componentName; sha256=[string]$stateFiles[$path] })
    }
    $newState = [ordered]@{
        schemaVersion = 1; sequence = $sequence; manifestSha256 = $ManifestSha256
        config = [ordered]@{ revision=[string]$config.revision; digest=$configDigest }
        resourcepacks = [ordered]@{ revision=[string]$resourcepacks.revision; digest=$resourcepackDigest }
        authenticatedManifest = if ($null -ne $AuthenticatedManifestBytes -and $null -ne $AuthenticatedSignatureBytes) {
            [ordered]@{ manifestBase64=[Convert]::ToBase64String($AuthenticatedManifestBytes); signatureBase64=[Convert]::ToBase64String($AuthenticatedSignatureBytes) }
        } else { $null }
        files = @($newStateFiles)
    }
    $stateBytes = (New-Object Text.UTF8Encoding($false)).GetBytes(((ConvertTo-Json -InputObject $newState -Depth 100) + "`n"))
    $statePath = Get-KxContentTargetPath $root '.kxcraft-content/state.json' 'config' -Internal
    $pendingPath = Get-KxContentTargetPath $root '.kxcraft-content/pending.json' 'config' -Internal
    [void](Ensure-KxContentPrivateDirectory $root '.kxcraft-content/backups')
    $backupRelativeRoot = '.kxcraft-content/backups/' + $transactionId
    $backupDirectory = Join-Path $root $backupRelativeRoot
    New-Item -ItemType Directory -Path $backupDirectory -Force | Out-Null
    $operations = [Collections.Generic.List[object]]::new()
    $order = 0
    foreach ($item in $plan) {
        $order++
        $nowExists = Test-Path -LiteralPath $item.Target -PathType Leaf
        if ([bool]$item.ExistedBefore -ne [bool]$nowExists) { throw "Selective-content target changed during preflight: $($item.Path)." }
        if ($nowExists -and (Get-KxContentSha256File $item.Target) -cne [string]$item.OriginalSha256) { throw "Selective-content target changed during preflight: $($item.Path)." }
        $backupRelative = $backupRelativeRoot + '/' + $item.Path
        $backupPath = Join-Path $root $backupRelative.Replace('/', [IO.Path]::DirectorySeparatorChar)
        if ($item.ExistedBefore) {
            $backupParent = Split-Path -Parent $backupPath
            if (!(Test-Path -LiteralPath $backupParent)) { New-Item -ItemType Directory -Path $backupParent -Force | Out-Null }
            Copy-Item -LiteralPath $item.Target -Destination $backupPath
            if ((Get-KxContentSha256File $backupPath) -cne $item.OriginalSha256) { throw "Backup verification failed for $($item.Path)." }
        }
        $operations.Add([ordered]@{ order=$order; path=$item.Path; component=$item.Component; existedBefore=$item.ExistedBefore; originalSha256=$item.OriginalSha256; targetSha256=$item.TargetSha256; backupRelative=$backupRelative })
    }
    $stateExisted = Test-Path -LiteralPath $statePath -PathType Leaf
    $stateBackupHash = ''
    if ($stateExisted) {
        $stateBackup = Join-Path $backupDirectory 'state.json'
        Copy-Item -LiteralPath $statePath -Destination $stateBackup
        $stateBackupHash = Get-KxContentSha256File $stateBackup
    }
    $journal = [ordered]@{ schema='kxcraft-content-transaction-v1'; transactionId=$transactionId; stateExisted=$stateExisted; stateSha256=$stateBackupHash; operations=@($operations) }
    Write-KxContentJsonAtomic $pendingPath $journal
    try {
        foreach ($item in $plan) {
            if ($item.Action -ceq 'remove') { Remove-Item -LiteralPath $item.Target -Force }
            else {
                Ensure-KxContentParent $root $item.Path $item.Component
                if (![string]::IsNullOrEmpty([string]$item.DesiredPath)) { Write-KxContentAtomicFile $item.Target $item.DesiredPath $item.TargetSha256 }
                else { Write-KxContentAtomicBytes $item.Target ([byte[]]$item.DesiredBytes) }
            }
            Write-KxContentLog $root ("APPLY $($item.Path) ($($item.Reason))")
        }
        Write-KxContentAtomicBytes $statePath $stateBytes
        Remove-Item -LiteralPath $pendingPath -Force
        if (Test-Path -LiteralPath $stagingDirectory -PathType Container) { Remove-Item -LiteralPath $stagingDirectory -Recurse -Force }
    } catch {
        $applyError = $_.Exception.Message
        try { Restore-KxContentPending $root $journal }
        catch { throw "Selective-content update failed ('$applyError') and automatic rollback needs recovery: $($_.Exception.Message)" }
        throw "Selective-content update failed and all content changes were rolled back: $applyError"
    }
    Write-KxContentLog $root ("COMMIT sequence=$sequence config=$($config.revision) resourcepacks=$($resourcepacks.revision) files=$($plan.Count)")
    try { Invoke-KxContentBackupRetention $root $transactionId }
    catch {
        $retentionMessage = [Regex]::Replace([string]$_.Exception.Message, '[\r\n\x00-\x1f]+', ' ')
        try { Write-KxContentLog $root ("RETENTION-WARN $retentionMessage") } catch { }
    }
    Write-Output ("KxCraft selective content verified: config $($config.revision), resource packs $($resourcepacks.revision); applied $($plan.Count) file changes.")
}

function Clear-KxContentStaging([string]$MinecraftDirectory) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $stagingRoot = Ensure-KxContentPrivateDirectory $root '.kxcraft-content/staging'
    foreach ($staleStage in @(Get-ChildItem -LiteralPath $stagingRoot -Directory -Force -ErrorAction SilentlyContinue)) {
        if ($staleStage.Name -cnotmatch '^[0-9a-f]{32}$' -or (($staleStage.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) { throw 'An unexpected object exists in selective-content staging; refusing to remove it.' }
        Remove-Item -LiteralPath $staleStage.FullName -Recurse -Force
    }
}

function Invoke-KxCraftSelectiveContentUpdateCore([string]$MinecraftDirectory, [string]$ManifestUrl, [string]$TrustedPublicKeyCspBase64) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $privateDirectory = Ensure-KxContentPrivateDirectory $root '.kxcraft-content'
    $pendingPath = Get-KxContentTargetPath $root '.kxcraft-content/pending.json' 'config' -Internal
    if (Test-Path -LiteralPath $pendingPath -PathType Leaf) {
        try { $pending = Get-Content -LiteralPath $pendingPath -Raw -ErrorAction Stop | ConvertFrom-Json -ErrorAction Stop }
        catch { throw 'An incomplete selective-content transaction exists and its journal cannot be read; launch blocked for safety.' }
        Restore-KxContentPending $root $pending
        Write-KxContentLog $root 'ROLLBACK recovered an interrupted previous transaction before fetching updates.'
    }
    Clear-KxContentStaging $root
    $manifestUri = Assert-KxContentManifestUri $ManifestUrl
    $signatureUri = [Uri]($ManifestUrl -replace 'manifest\.json$', 'manifest.sig')
    $manifestBytes = $null
    $signatureBytes = $null
    $manifestBytes = Get-KxContentHttpsBytes $manifestUri 1048576 'Selective-content manifest'
    $signatureBytes = Get-KxContentHttpsBytes $signatureUri 16384 'Selective-content signature'
    if (!(Test-KxContentManifestSignature $manifestBytes $signatureBytes $TrustedPublicKeyCspBase64)) { throw 'Selective-content manifest signature is invalid; no content files were changed.' }
    $manifestSha = Get-KxContentSha256Bytes $manifestBytes
    $manifestText = Get-KxContentStrictUtf8 $manifestBytes
    try {
        Assert-KxJsonNoDuplicateProperties $manifestText
        $manifest = ConvertFrom-Json -InputObject $manifestText -ErrorAction Stop
    }
    catch { throw "Signed selective-content manifest is invalid JSON: $($_.Exception.Message)" }
    Invoke-KxCraftContentManifest $root $manifest $manifestSha $manifestBytes $signatureBytes
}

function Invoke-KxCraftSelectiveContentUpdate([string]$MinecraftDirectory, [string]$ManifestUrl, [string]$TrustedPublicKeyCspBase64) {
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    $lock = $null
    try {
        $lock = Enter-KxContentUpdateLock $root
        Invoke-KxCraftSelectiveContentUpdateCore $root $ManifestUrl $TrustedPublicKeyCspBase64
    } catch {
        Write-KxContentFailureLogBestEffort $root $_
        throw
    } finally {
        if ($null -ne $lock) { $lock.Dispose() }
    }
}

if ($null -eq ('KxCraftServerDatHotfix' -as [type])) {
    Add-Type -Language CSharp -ErrorAction Stop -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Text;

public static class KxCraftServerDatHotfix
{
    private const int MaxCompressedBytes = 2097152;
    private const int MaxNbtBytes = 8388608;
    private const int MaxCollectionItems = 100000;
    private const string OldName = "KxCraft";
    private const string NewName = "mc.kabbix.com";
    private const string TargetAddress = "mc.kabbix.com";

    private sealed class StringValue
    {
        public string Value;
        public int LengthOffset;
        public int ValueOffset;
        public int ByteLength;
    }

    private sealed class ServerEntry
    {
        public string Name;
        public string Address;
        public int NameCount;
        public int AddressCount;
        public StringValue NameValue;
    }

    private sealed class ParsedFile
    {
        public bool Gzip;
        public byte[] Nbt;
        public List<ServerEntry> Servers = new List<ServerEntry>();
    }

    private sealed class Cursor
    {
        public readonly byte[] Data;
        public int Position;
        public int Items;

        public Cursor(byte[] data) { Data = data; Position = 0; Items = 0; }
        public void Need(int count)
        {
            if (count < 0 || Position < 0 || Position > Data.Length - count) throw new InvalidDataException("Truncated or invalid NBT data.");
        }
        public byte Byte()
        {
            Need(1);
            return Data[Position++];
        }
        public int UShort()
        {
            Need(2);
            int value = (Data[Position] << 8) | Data[Position + 1];
            Position += 2;
            return value;
        }
        public int Int32()
        {
            Need(4);
            int value = unchecked((int)(((uint)Data[Position] << 24) | ((uint)Data[Position + 1] << 16) | ((uint)Data[Position + 2] << 8) | Data[Position + 3]));
            Position += 4;
            return value;
        }
        public long Int64()
        {
            Need(8);
            long value = unchecked((long)(((ulong)Data[Position] << 56) | ((ulong)Data[Position + 1] << 48) | ((ulong)Data[Position + 2] << 40) | ((ulong)Data[Position + 3] << 32) | ((ulong)Data[Position + 4] << 24) | ((ulong)Data[Position + 5] << 16) | ((ulong)Data[Position + 6] << 8) | Data[Position + 7]));
            Position += 8;
            return value;
        }
        public StringValue String()
        {
            StringValue value = new StringValue();
            value.LengthOffset = Position;
            value.ByteLength = UShort();
            value.ValueOffset = Position;
            Need(value.ByteLength);
            value.Value = Encoding.UTF8.GetString(Data, Position, value.ByteLength);
            Position += value.ByteLength;
            return value;
        }
        public void CountItems(int count)
        {
            if (count < 0 || count > MaxCollectionItems || Items > MaxCollectionItems - count) throw new InvalidDataException("NBT collection exceeds safe bounds.");
            Items += count;
        }
    }

    public static string RenameKxCraftEntry(string minecraftDirectory)
    {
        string root = Path.GetFullPath(minecraftDirectory);
        string path = Path.Combine(root, "servers.dat");
        if (!File.Exists(path)) return "servers.dat: no se encontró el archivo; se conservó el perfil.";
        FileAttributes attributes = File.GetAttributes(path);
        if ((attributes & FileAttributes.ReparsePoint) != 0) return "servers.dat: ruta redirigida; se conservó el archivo.";
        if ((attributes & FileAttributes.ReadOnly) != 0) return "servers.dat: archivo de solo lectura; se conservó sin cambios.";
        FileInfo info = new FileInfo(path);
        if (info.Length < 4 || info.Length > MaxCompressedBytes) return "servers.dat: tamaño fuera del formato admitido; se conservó sin cambios.";

        byte[] original = File.ReadAllBytes(path);
        ParsedFile parsed;
        try { parsed = ParseFile(original); }
        catch (InvalidDataException) { return "servers.dat: NBT no reconocido o incompleto; se conservó sin cambios."; }
        catch (IOException) { return "servers.dat: compresión no válida; se conservó sin cambios."; }

        int already = 0;
        int conflicts = 0;
        List<ServerEntry> oldEntries = new List<ServerEntry>();
        foreach (ServerEntry server in parsed.Servers)
        {
            if (server.NameCount != 1 || server.AddressCount != 1) continue;
            if (String.Equals(server.Name, NewName, StringComparison.Ordinal))
            {
                if (String.Equals(server.Address, TargetAddress, StringComparison.OrdinalIgnoreCase)) already++;
                else conflicts++;
            }
            if (String.Equals(server.Name, OldName, StringComparison.Ordinal) && String.Equals(server.Address, TargetAddress, StringComparison.OrdinalIgnoreCase)) oldEntries.Add(server);
        }
        if (already == 1 && oldEntries.Count == 0 && conflicts == 0) return "servers.dat: la entrada ya figura como mc.kabbix.com.";
        if (already > 0 || conflicts > 0) return "servers.dat: ya existe una entrada con el nombre mc.kabbix.com; se conservó la lista para evitar duplicados.";
        if (oldEntries.Count == 0) return "servers.dat: no se encontró una única entrada KxCraft para mc.kabbix.com; se conservó la lista.";
        if (oldEntries.Count != 1 || oldEntries[0].NameValue == null) return "servers.dat: la entrada objetivo es ambigua; se conservó la lista.";

        byte[] patchedNbt = ReplaceString(parsed, oldEntries[0].NameValue, NewName);
        byte[] replacement = parsed.Gzip ? Compress(patchedNbt) : patchedNbt;
        if (replacement.Length > MaxCompressedBytes) throw new IOException("Migrated servers.dat exceeds the safe size limit.");

        string directory = Path.GetDirectoryName(path);
        string token = Guid.NewGuid().ToString("N");
        string temp = Path.Combine(directory, ".kxcraft-servers-" + token + ".tmp");
        string backup = Path.Combine(directory, ".kxcraft-servers-" + token + ".bak");
        bool replaced = false;
        bool preserveBackup = false;
        try
        {
            File.WriteAllBytes(temp, replacement);
            File.Replace(temp, path, backup);
            replaced = true;
            ParsedFile verified = ParseFile(File.ReadAllBytes(path));
            int verifiedCount = 0;
            foreach (ServerEntry server in verified.Servers)
            {
                if (server.NameCount == 1 && server.AddressCount == 1 && String.Equals(server.Name, NewName, StringComparison.Ordinal) && String.Equals(server.Address, TargetAddress, StringComparison.OrdinalIgnoreCase)) verifiedCount++;
            }
            if (verifiedCount != 1) throw new IOException("Post-write servers.dat validation failed.");
            File.SetAttributes(path, attributes);
            if (File.Exists(backup)) File.Delete(backup);
            return "servers.dat: nombre de KxCraft cambiado a mc.kabbix.com; las demás etiquetas NBT se conservaron.";
        }
        catch
        {
            if (replaced && File.Exists(backup))
            {
                try
                {
                    string failed = path + ".kxcraft-failed-" + token;
                    if (File.Exists(path)) File.Replace(backup, path, failed);
                    else File.Move(backup, path);
                    if (File.Exists(failed)) File.Delete(failed);
                }
                catch
                {
                    preserveBackup = true;
                    throw new IOException("servers.dat migration failed and its original backup was preserved at " + backup + ".");
                }
            }
            throw;
        }
        finally
        {
            if (File.Exists(temp)) File.Delete(temp);
            if (File.Exists(backup) && !preserveBackup) File.Delete(backup);
        }
    }

    private static ParsedFile ParseFile(byte[] bytes)
    {
        if (bytes == null || bytes.Length < 4 || bytes.Length > MaxCompressedBytes) throw new InvalidDataException("Invalid servers.dat size.");
        bool gzip = bytes.Length >= 2 && bytes[0] == 0x1f && bytes[1] == 0x8b;
        byte[] nbt = gzip ? Decompress(bytes) : bytes;
        Cursor cursor = new Cursor(nbt);
        if (cursor.Byte() != 10) throw new InvalidDataException("servers.dat root is not a compound.");
        cursor.String();
        ParsedFile result = new ParsedFile();
        result.Gzip = gzip;
        result.Nbt = nbt;
        bool sawServers = false;
        while (true)
        {
            byte type = cursor.Byte();
            if (type == 0) break;
            if (type > 12) throw new InvalidDataException("Unknown NBT tag type.");
            string name = cursor.String().Value;
            if (String.Equals(name, "servers", StringComparison.Ordinal))
            {
                if (sawServers || type != 9) throw new InvalidDataException("servers list is duplicated or malformed.");
                sawServers = true;
                byte elementType = cursor.Byte();
                int count = cursor.Int32();
                cursor.CountItems(count);
                if (elementType > 12 || (count > 0 && elementType != 10)) throw new InvalidDataException("servers list must contain compounds.");
                for (int i = 0; i < count; i++) result.Servers.Add(ReadServer(cursor));
            }
            else SkipPayload(cursor, type, 1);
        }
        if (cursor.Position != nbt.Length) throw new InvalidDataException("Trailing bytes after servers.dat root compound.");
        return result;
    }

    private static ServerEntry ReadServer(Cursor cursor)
    {
        ServerEntry entry = new ServerEntry();
        while (true)
        {
            byte type = cursor.Byte();
            if (type == 0) break;
            if (type > 12) throw new InvalidDataException("Unknown server entry NBT tag type.");
            string tagName = cursor.String().Value;
            if (type == 8 && String.Equals(tagName, "name", StringComparison.Ordinal))
            {
                StringValue value = cursor.String();
                entry.NameCount++;
                entry.Name = value.Value;
                entry.NameValue = value;
            }
            else if (type == 8 && String.Equals(tagName, "ip", StringComparison.Ordinal))
            {
                entry.AddressCount++;
                entry.Address = cursor.String().Value;
            }
            else SkipPayload(cursor, type, 1);
        }
        return entry;
    }

    private static void SkipPayload(Cursor cursor, byte type, int depth)
    {
        if (depth > 64) throw new InvalidDataException("NBT nesting is too deep.");
        switch (type)
        {
            case 1: cursor.Need(1); cursor.Position += 1; return;
            case 2: cursor.Need(2); cursor.Position += 2; return;
            case 3: cursor.Need(4); cursor.Position += 4; return;
            case 4: cursor.Int64(); return;
            case 5: cursor.Need(4); cursor.Position += 4; return;
            case 6: cursor.Need(8); cursor.Position += 8; return;
            case 7:
            {
                int count = cursor.Int32(); cursor.CountItems(count); cursor.Need(count); cursor.Position += count; return;
            }
            case 8: cursor.String(); return;
            case 9:
            {
                byte elementType = cursor.Byte(); int count = cursor.Int32(); cursor.CountItems(count);
                if (elementType > 12 || (count > 0 && elementType == 0)) throw new InvalidDataException("Malformed NBT list.");
                for (int i = 0; i < count; i++) SkipPayload(cursor, elementType, depth + 1);
                return;
            }
            case 10:
                while (true)
                {
                    byte childType = cursor.Byte();
                    if (childType == 0) return;
                    if (childType > 12) throw new InvalidDataException("Unknown nested NBT tag type.");
                    cursor.String(); SkipPayload(cursor, childType, depth + 1);
                }
            case 11:
            {
                int count = cursor.Int32(); cursor.CountItems(count); long bytes = (long)count * 4L;
                if (bytes > Int32.MaxValue) throw new InvalidDataException("NBT int array exceeds bounds.");
                cursor.Need((int)bytes); cursor.Position += (int)bytes; return;
            }
            case 12:
            {
                int count = cursor.Int32(); cursor.CountItems(count); long bytes = (long)count * 8L;
                if (bytes > Int32.MaxValue) throw new InvalidDataException("NBT long array exceeds bounds.");
                cursor.Need((int)bytes); cursor.Position += (int)bytes; return;
            }
            default: throw new InvalidDataException("Unknown NBT tag type.");
        }
    }

    private static byte[] ReplaceString(ParsedFile parsed, StringValue target, string value)
    {
        byte[] replacement = Encoding.UTF8.GetBytes(value);
        if (replacement.Length > UInt16.MaxValue) throw new InvalidDataException("Replacement NBT string is too long.");
        byte[] source = parsed.Nbt;
        if (target.LengthOffset < 0 || target.ValueOffset < target.LengthOffset + 2 ||
            target.ValueOffset + target.ByteLength > source.Length) throw new InvalidDataException("Target NBT string offsets are invalid.");
        using (MemoryStream output = new MemoryStream(source.Length + replacement.Length - target.ByteLength))
        {
            output.Write(source, 0, target.LengthOffset);
            output.WriteByte((byte)((replacement.Length >> 8) & 0xff));
            output.WriteByte((byte)(replacement.Length & 0xff));
            output.Write(replacement, 0, replacement.Length);
            int remainderOffset = target.ValueOffset + target.ByteLength;
            output.Write(source, remainderOffset, source.Length - remainderOffset);
            return output.ToArray();
        }
    }

    private static byte[] Decompress(byte[] bytes)
    {
        using (MemoryStream source = new MemoryStream(bytes, false))
        using (GZipStream gzip = new GZipStream(source, CompressionMode.Decompress))
        using (MemoryStream destination = new MemoryStream())
        {
            byte[] buffer = new byte[8192];
            int read;
            while ((read = gzip.Read(buffer, 0, buffer.Length)) > 0)
            {
                if (destination.Length + read > MaxNbtBytes) throw new InvalidDataException("Expanded NBT exceeds safe bounds.");
                destination.Write(buffer, 0, read);
            }
            return destination.ToArray();
        }
    }

    private static byte[] Compress(byte[] bytes)
    {
        using (MemoryStream destination = new MemoryStream())
        {
            using (GZipStream gzip = new GZipStream(destination, CompressionMode.Compress, true)) gzip.Write(bytes, 0, bytes.Length);
            return destination.ToArray();
        }
    }
}
'@
}

function Invoke-KxCraftServerDatMigration([string]$MinecraftDirectory) {
    if ([string]::IsNullOrWhiteSpace($MinecraftDirectory)) { throw 'Minecraft directory is unavailable for the servers.dat migration.' }
    $root = [IO.Path]::GetFullPath($MinecraftDirectory)
    if (!(Test-Path -LiteralPath $root -PathType Container)) { throw 'Minecraft directory is unavailable for the servers.dat migration.' }
    $rootItem = Get-Item -LiteralPath $root -Force
    if (($rootItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Minecraft directory is redirected; servers.dat migration was refused.' }
    return [KxCraftServerDatHotfix]::RenameKxCraftEntry($root)
}
