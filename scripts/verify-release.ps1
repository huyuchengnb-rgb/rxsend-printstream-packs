#Requires -Version 5.1
<#
.SYNOPSIS
    校验 RXSend / MIO 枪械印花集美化包全部发布资产的完整性、载荷一致性与零冲突状态。
.DESCRIPTION
    核对本地目录中的 5 个单包 ZIP、5 个单包 GMA、1 个五款合集 ZIP 与 SHA256SUMS.txt，
    检查归档与 GMAD v3 文件头完整性、addon.json、全部预期材质文件、ZIP/GMA/合集三端材质载荷一致性，
    以及跨武器零路径冲突。
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Dir "D:\Downloads\printstream-v1.0.0"
#>

[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Dir = ".",

    [string]$SumsFile = "",

    [switch]$SkipHash
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression.FileSystem

$CollectionZip = "rxsend-printstream-collection.zip"

$ExpectedPacks = @(
    @{
        Label         = "沙漠之鹰 · 前段细节版"
        Zip           = "desert-eagle-printstream.zip"
        Gma           = "desert-eagle-printstream.gma"
        AddonFolder   = "沙漠之鹰印花集"
        ExpectedFiles = @(
            "materials/models/weapons/deserteagle/de-d.vtf",
            "materials/models/weapons/deserteagle/deagle.vmt",
            "materials/models/weapons/deserteagle/grip.vmt",
            "materials/models/rx_de_ceramic_arc/coating_exponent.vtf",
            "materials/models/rx_de_ceramic_arc/coating_specular.vtf"
        )
    },
    @{
        Label         = "SQ300 · 花纹版"
        Zip           = "sq300-printstream.zip"
        Gma           = "sq300-printstream.gma"
        AddonFolder   = "SQ300 印花集 花纹版"
        ExpectedFiles = @(
            "materials/models/weapons/sq300/upper.vmt",
            "materials/models/weapons/sq300/upper.vtf",
            "materials/models/weapons/sq300/upper_norm.vtf",
            "materials/models/weapons/sq300/lower.vmt",
            "materials/models/weapons/sq300/lower.vtf",
            "materials/models/weapons/sq300/lower_norm.vtf",
            "materials/models/weapons/sq300/silencer.vmt",
            "materials/models/weapons/sq300/silencer.vtf",
            "materials/models/weapons/sq300/sight.vtf",
            "materials/models/weapons/sq300/sight_norm.vtf",
            "materials/models/rx_sq300_printstream/pearl_spread.vtf"
        )
    },
    @{
        Label         = "法玛斯 · 细节版"
        Zip           = "famas-printstream.zip"
        Gma           = "famas-printstream.gma"
        AddonFolder   = "法玛斯印花集 细节版"
        ExpectedFiles = @(
            "materials/models/weapons/famas/famas_diff.vtf",
            "materials/models/weapons/famas/famas_diff.vmt",
            "materials/models/weapons/famas/famas_diff_metal.vmt",
            "materials/models/rx_famas_printstream/pearl_spread.vtf"
        )
    },
    @{
        Label         = "AK-27 · CS2 印花集版"
        Zip           = "ak27-printstream.zip"
        Gma           = "ak27-printstream.gma"
        AddonFolder   = "AK-27 印花集"
        ExpectedFiles = @(
            "materials/bo7/kite/bar/kite_b_d_hg.vmt",
            "materials/bo7/kite/bar/kite_b_d_hg_rgb.vtf",
            "materials/bo7/kite/kite_rec_1.vmt",
            "materials/bo7/kite/kite_rec_1_rgb.vtf",
            "materials/bo7/kite/kite_rec_2.vmt",
            "materials/bo7/kite/kite_rec_2_rgb.vtf",
            "materials/bo7/kite/mag/kite_m_d.vmt",
            "materials/bo7/kite/mag/kite_m_d_rgb.vtf",
            "materials/bo7/kite/psg/kite_p_l.vmt",
            "materials/bo7/kite/psg/kite_p_l_rgb.vtf",
            "materials/bo7/kite/sto/kite_s_d.vmt",
            "materials/bo7/kite/sto/kite_s_d_rgb.vtf",
            "materials/models/rx_kite_printstream/pearl_spread.vtf"
        )
    },
    @{
        Label         = "UIU 渗透者爪子刀 · 印花集"
        Zip           = "fbi-knife-printstream.zip"
        Gma           = "fbi-knife-printstream.gma"
        AddonFolder   = "UIU渗透者爪子刀 印花集"
        ExpectedFiles = @(
            "materials/models/all_scp_models/fbi/weapons/karam.vmt",
            "materials/models/all_scp_models/fbi/weapons/karam.vtf"
        )
    }
)

function Read-NullTerminatedUtf8([System.IO.BinaryReader]$Reader) {
    $bytes = New-Object System.Collections.Generic.List[byte]
    while ($Reader.BaseStream.Position -lt $Reader.BaseStream.Length) {
        $b = $Reader.ReadByte()
        if ($b -eq 0) { break }
        $bytes.Add($b)
    }
    return [System.Text.Encoding]::UTF8.GetString($bytes.ToArray())
}

function Read-GmaPayloadMap([string]$GmaPath) {
    $fs = $null
    $br = $null
    try {
        $fs = [System.IO.File]::OpenRead($GmaPath)
        $br = New-Object System.IO.BinaryReader($fs)
        $magic = [System.Text.Encoding]::ASCII.GetString($br.ReadBytes(4))
        if ($magic -ne "GMAD") {
            throw "无效的 GMA 魔数：$magic（期望 GMAD）"
        }
        $ver = $br.ReadByte()
        [void]$br.ReadUInt64() # SteamID
        [void]$br.ReadUInt64() # Timestamp
        if ($ver -gt 1) {
            while ($true) {
                $req = Read-NullTerminatedUtf8 $br
                if ([string]::IsNullOrEmpty($req)) { break }
            }
        }
        $addonName = Read-NullTerminatedUtf8 $br
        [void](Read-NullTerminatedUtf8 $br) # Description
        [void](Read-NullTerminatedUtf8 $br) # Author
        [void]$br.ReadInt32() # Addon version

        $map = @{}
        while ($fs.Position -lt $fs.Length) {
            $fileNum = $br.ReadUInt32()
            if ($fileNum -eq 0) { break }
            $relPath = (Read-NullTerminatedUtf8 $br).Replace('\', '/').ToLowerInvariant()
            $size = $br.ReadInt64()
            [void]$br.ReadUInt32() # CRC32
            $map[$relPath] = $size
        }
        return [PSCustomObject]@{
            Version = $ver
            Name    = $addonName
            Files   = $map
        }
    } finally {
        if ($null -ne $br) { $br.Dispose() }
        if ($null -ne $fs) { $fs.Dispose() }
    }
}

function Verify-FileHash([string]$FileName, [string]$FullPath) {
    if ($SkipHash) { return $true }
    if (-not $ExpectedHashes.ContainsKey($FileName)) {
        Write-Host "  [FAIL] SHA256SUMS.txt 中缺少 $FileName 的记录" -ForegroundColor Red
        return $false
    }
    $actual = (Get-FileHash -LiteralPath $FullPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -ne $ExpectedHashes[$FileName]) {
        Write-Host "  [FAIL] $FileName SHA-256 不匹配！" -ForegroundColor Red
        Write-Host "         期望：$($ExpectedHashes[$FileName])" -ForegroundColor Red
        Write-Host "         实际：$actual" -ForegroundColor Red
        return $false
    }
    Write-Host "  [OK]   SHA-256 校验通过 ($($actual.Substring(0, 12))...)" -ForegroundColor Green
    return $true
}

function Compare-PayloadMaps([hashtable]$MapA, [hashtable]$MapB, [string]$LabelA, [string]$LabelB) {
    $diffs = @()
    foreach ($k in $MapA.Keys) {
        if (-not $MapB.ContainsKey($k)) {
            $diffs += "$LabelB 缺少 $k"
        } elseif ($MapA[$k] -ne $MapB[$k]) {
            $diffs += "$k 大小不一致 ($LabelA=$($MapA[$k]), $LabelB=$($MapB[$k]))"
        }
    }
    foreach ($k in $MapB.Keys) {
        if (-not $MapA.ContainsKey($k)) {
            $diffs += "$LabelA 缺少 $k"
        }
    }
    return $diffs
}

$ResolvedDir = (Resolve-Path -LiteralPath $Dir).Path
if ([string]::IsNullOrWhiteSpace($SumsFile)) {
    $SumsFile = Join-Path $ResolvedDir "SHA256SUMS.txt"
}

$ExpectedHashes = @{}
if (-not $SkipHash) {
    if (-not (Test-Path -LiteralPath $SumsFile)) {
        Write-Error "未找到校验清单文件：$SumsFile（如需跳过哈希核对，可附加 -SkipHash）"
        exit 1
    }
    foreach ($line in (Get-Content -LiteralPath $SumsFile -Encoding UTF8)) {
        if ($line -match '^\s*([0-9a-fA-F]{64})\s+\*?(.+?)\s*$') {
            $ExpectedHashes[$matches[2].Trim()] = $matches[1].ToLowerInvariant()
        }
    }
    Write-Host "[INFO] 已读取校验清单：$SumsFile（共 $($ExpectedHashes.Count) 条记录）" -ForegroundColor Cyan
}

$HasError = $false
$PathOwners = @{}
$SingleZipPayloads = @{}

foreach ($pack in $ExpectedPacks) {
    Write-Host ""
    Write-Host "=== 检查 $($pack.Label) ===" -ForegroundColor White

    $zipPath = Join-Path $ResolvedDir $pack.Zip
    $gmaPath = Join-Path $ResolvedDir $pack.Gma
    $zipMap = $null

    # 1. 检查单枪 ZIP
    if (-not (Test-Path -LiteralPath $zipPath)) {
        Write-Host "  [FAIL] 缺少单枪 ZIP：$zipPath" -ForegroundColor Red
        $HasError = $true
    } else {
        if (-not (Verify-FileHash -FileName $pack.Zip -FullPath $zipPath)) {
            $HasError = $true
        }
        $zip = $null
        try {
            $zip = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
            $files = @($zip.Entries | Where-Object { $_.FullName -notmatch '/$' })
            $addonRoots = @(
                $files | ForEach-Object {
                    $norm = $_.FullName.Replace('\', '/')
                    $parts = $norm -split '/'
                    if ($parts.Length -ge 2 -and ($parts[1] -eq 'materials' -or $parts[1] -eq 'models' -or $parts[1] -eq 'addon.json')) {
                        $parts[0]
                    }
                } | Sort-Object -Unique
            )

            if ($addonRoots.Count -ne 1 -or (-not $addonRoots[0].Equals($pack.AddonFolder, [System.StringComparison]::OrdinalIgnoreCase))) {
                Write-Host "  [FAIL] ZIP 期望唯一根目录 '$($pack.AddonFolder)'，实际检测到：$($addonRoots -join ', ')" -ForegroundColor Red
                $HasError = $true
            } else {
                $prefix = "$($addonRoots[0])/"
                $hasAddonJson = $false
                $zipMap = @{}
                foreach ($entry in $files) {
                    $norm = $entry.FullName.Replace('\', '/')
                    if (-not $norm.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) { continue }
                    $rel = $norm.Substring($prefix.Length).ToLowerInvariant()
                    if ($rel -eq "addon.json") {
                        $hasAddonJson = $true
                    } elseif ($rel.StartsWith("materials/") -or $rel.StartsWith("models/") -or $rel.StartsWith("sound/")) {
                        $zipMap[$rel] = $entry.Length
                        if (-not $PathOwners.ContainsKey($rel)) {
                            $PathOwners[$rel] = New-Object System.Collections.Generic.List[string]
                        }
                        $PathOwners[$rel].Add($pack.Zip)
                    }
                }

                if (-not $hasAddonJson) {
                    Write-Host "  [FAIL] ZIP 根目录缺少 addon.json" -ForegroundColor Red
                    $HasError = $true
                }

                $missing = @($pack.ExpectedFiles | Where-Object { -not $zipMap.ContainsKey($_.ToLowerInvariant()) })
                if ($missing.Count -gt 0) {
                    Write-Host "  [FAIL] ZIP 缺少预期材质：$($missing -join ', ')" -ForegroundColor Red
                    $HasError = $true
                } else {
                    $sizeMB = [Math]::Round((Get-Item -LiteralPath $zipPath).Length / 1MB, 2)
                    Write-Host "  [OK]   ZIP 完整 | Addon：$($addonRoots[0]) | 材质数：$($zipMap.Count) | 大小：$sizeMB MB" -ForegroundColor Green
                    $SingleZipPayloads[$pack.AddonFolder] = $zipMap
                }
            }
        } catch {
            Write-Host "  [FAIL] 读取 ZIP 失败：$($_.Exception.Message)" -ForegroundColor Red
            $HasError = $true
        } finally {
            if ($null -ne $zip) { $zip.Dispose() }
        }
    }

    # 2. 检查单枪 GMA 并与单枪 ZIP 载荷逐项比对
    if (-not (Test-Path -LiteralPath $gmaPath)) {
        Write-Host "  [FAIL] 缺少单枪 GMA：$gmaPath" -ForegroundColor Red
        $HasError = $true
    } else {
        if (-not (Verify-FileHash -FileName $pack.Gma -FullPath $gmaPath)) {
            $HasError = $true
        }
        try {
            $gmaInfo = Read-GmaPayloadMap -GmaPath $gmaPath
            $missingGma = @($pack.ExpectedFiles | Where-Object { -not $gmaInfo.Files.ContainsKey($_.ToLowerInvariant()) })
            if ($missingGma.Count -gt 0) {
                Write-Host "  [FAIL] GMA 缺少预期材质：$($missingGma -join ', ')" -ForegroundColor Red
                $HasError = $true
            } else {
                $gmaMB = [Math]::Round((Get-Item -LiteralPath $gmaPath).Length / 1MB, 2)
                Write-Host "  [OK]   GMA 完整 | GMAD v$($gmaInfo.Version) | 名称：$($gmaInfo.Name) | 条目：$($gmaInfo.Files.Count) | 大小：$gmaMB MB" -ForegroundColor Green
            }

            if ($null -ne $zipMap) {
                $diffs = @(Compare-PayloadMaps -MapA $zipMap -MapB $gmaInfo.Files -LabelA "ZIP" -LabelB "GMA")
                if ($diffs.Count -gt 0) {
                    Write-Host "  [FAIL] ZIP 与 GMA 材质载荷不一致：$($diffs -join '; ')" -ForegroundColor Red
                    $HasError = $true
                } else {
                    Write-Host "  [OK]   ZIP 与 GMA 材质载荷 100% 一致" -ForegroundColor Green
                }
            }
        } catch {
            Write-Host "  [FAIL] 解析 GMA 失败：$($_.Exception.Message)" -ForegroundColor Red
            $HasError = $true
        }
    }
}

# 3. 检查五款合集 ZIP
Write-Host ""
Write-Host "=== 检查五款合集 ($CollectionZip) ===" -ForegroundColor White
$collPath = Join-Path $ResolvedDir $CollectionZip
if (-not (Test-Path -LiteralPath $collPath)) {
    Write-Host "  [FAIL] 缺少五款合集：$collPath" -ForegroundColor Red
    $HasError = $true
} else {
    if (-not (Verify-FileHash -FileName $CollectionZip -FullPath $collPath)) {
        $HasError = $true
    }
    $zip = $null
    try {
        $zip = [System.IO.Compression.ZipFile]::OpenRead($collPath)
        $files = @($zip.Entries | Where-Object { $_.FullName -notmatch '/$' })
        $collMaps = @{}
        foreach ($pack in $ExpectedPacks) {
            $prefix = "$($pack.AddonFolder)/"
            $subMap = @{}
            $hasJson = $false
            foreach ($entry in $files) {
                $norm = $entry.FullName.Replace('\', '/')
                if (-not $norm.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) { continue }
                $rel = $norm.Substring($prefix.Length).ToLowerInvariant()
                if ($rel -eq "addon.json") {
                    $hasJson = $true
                } elseif ($rel.StartsWith("materials/") -or $rel.StartsWith("models/") -or $rel.StartsWith("sound/")) {
                    $subMap[$rel] = $entry.Length
                }
            }
            if (-not $hasJson) {
                Write-Host "  [FAIL] 合集内 '$($pack.AddonFolder)' 缺少 addon.json" -ForegroundColor Red
                $HasError = $true
            }
            if ($SingleZipPayloads.ContainsKey($pack.AddonFolder)) {
                $diffs = @(Compare-PayloadMaps -MapA $SingleZipPayloads[$pack.AddonFolder] -MapB $subMap -LabelA $pack.Zip -LabelB "合集")
                if ($diffs.Count -gt 0) {
                    Write-Host "  [FAIL] 合集内 '$($pack.AddonFolder)' 与单枪 ZIP 载荷不一致：$($diffs -join '; ')" -ForegroundColor Red
                    $HasError = $true
                }
            }
            $collMaps[$pack.AddonFolder] = $subMap
        }
        $collMB = [Math]::Round((Get-Item -LiteralPath $collPath).Length / 1MB, 2)
        Write-Host "  [OK]   合集结构完整 | 包含 $($ExpectedPacks.Count) 个独立 addon 目录 | 大小：$collMB MB" -ForegroundColor Green
    } catch {
        Write-Host "  [FAIL] 读取五款合集失败：$($_.Exception.Message)" -ForegroundColor Red
        $HasError = $true
    } finally {
        if ($null -ne $zip) { $zip.Dispose() }
    }
}

# 4. 跨包路径冲突检测
Write-Host ""
Write-Host "=== 跨包路径冲突检测 ===" -ForegroundColor White
$conflicts = @($PathOwners.GetEnumerator() | Where-Object { $_.Value.Count -gt 1 })
if ($conflicts.Count -gt 0) {
    foreach ($c in $conflicts) {
        Write-Host "  [FAIL] 路径冲突：$($c.Key) <- $($c.Value -join ', ')" -ForegroundColor Red
    }
    $HasError = $true
} else {
    Write-Host "  [OK]   五款涂装零路径冲突（共检查 $($PathOwners.Count) 个独立材质文件）" -ForegroundColor Green
}

Write-Host ""
if ($HasError) {
    Write-Host "校验未通过，请查看上方 [FAIL] 项。" -ForegroundColor Red
    exit 1
}

Write-Host "全部 11 个发布包（5 ZIP + 5 GMA + 1 合集）校验通过！" -ForegroundColor Green
exit 0
