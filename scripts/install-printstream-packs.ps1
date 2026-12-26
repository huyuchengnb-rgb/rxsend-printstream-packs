#Requires -Version 5.1
<#
.SYNOPSIS
    RXSend / MIO 印花集美化包（4 枪械 + 1 近战）Windows 一键安装、冲突检测与卸载脚本。
.DESCRIPTION
    自动定位 Steam 下的 GarrysMod\garrysmod\addons 目录，支持从 GitHub Releases 下载或读取本地
    ZIP / GMA / 五款合集包，自动核对 SHA-256、同时扫描目录与 .gma 中的同路径旧涂装冲突，
    并按正确层级安装（切换 ZIP/GMA 格式时自动清理另一种格式的本合集旧文件）。
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs all
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs deagle,famas
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs ak27
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs knife
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs all -Format gma
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -CheckConflicts
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs all -Uninstall
#>

[CmdletBinding()]
param(
    [string[]]$Packs = @(),

    [ValidateSet("zip", "gma")]
    [string]$Format = "zip",

    [string]$AddonsDir = "",

    [string]$Tag = "latest",

    [string]$LocalDir = "",

    [switch]$CheckConflicts,

    [switch]$Uninstall,

    [switch]$SkipVerify,

    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression.FileSystem
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$Repo = "huyuchengnb-rgb/rxsend-printstream-packs"
$CollectionZip = "rxsend-printstream-collection.zip"

$Catalog = @(
    [PSCustomObject]@{
        Id            = "deagle"
        Aliases       = @("deagle", "desert-eagle", "deserteagle", "de")
        Weapon        = "沙漠之鹰"
        Edition       = "前段细节版"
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
        OverrideFiles = @(
            "materials/models/weapons/deserteagle/de-d.vtf",
            "materials/models/weapons/deserteagle/deagle.vmt",
            "materials/models/weapons/deserteagle/grip.vmt"
        )
    },
    [PSCustomObject]@{
        Id            = "sq300"
        Aliases       = @("sq300", "sq")
        Weapon        = "SQ300"
        Edition       = "花纹版"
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
        OverrideFiles = @(
            "materials/models/weapons/sq300/upper.vmt",
            "materials/models/weapons/sq300/upper.vtf",
            "materials/models/weapons/sq300/upper_norm.vtf",
            "materials/models/weapons/sq300/lower.vmt",
            "materials/models/weapons/sq300/lower.vtf",
            "materials/models/weapons/sq300/lower_norm.vtf",
            "materials/models/weapons/sq300/silencer.vmt",
            "materials/models/weapons/sq300/silencer.vtf",
            "materials/models/weapons/sq300/sight.vtf",
            "materials/models/weapons/sq300/sight_norm.vtf"
        )
    },
    [PSCustomObject]@{
        Id            = "famas"
        Aliases       = @("famas")
        Weapon        = "法玛斯"
        Edition       = "细节版"
        Zip           = "famas-printstream.zip"
        Gma           = "famas-printstream.gma"
        AddonFolder   = "法玛斯印花集 细节版"
        ExpectedFiles = @(
            "materials/models/weapons/famas/famas_diff.vtf",
            "materials/models/weapons/famas/famas_diff.vmt",
            "materials/models/weapons/famas/famas_diff_metal.vmt",
            "materials/models/rx_famas_printstream/pearl_spread.vtf"
        )
        OverrideFiles = @(
            "materials/models/weapons/famas/famas_diff.vtf",
            "materials/models/weapons/famas/famas_diff.vmt",
            "materials/models/weapons/famas/famas_diff_metal.vmt"
        )
    },
    [PSCustomObject]@{
        Id            = "ak27"
        Aliases       = @("ak27", "ak-27")
        Weapon        = "AK-27"
        Edition       = "CS2 印花集版"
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
        OverrideFiles = @(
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
            "materials/bo7/kite/sto/kite_s_d_rgb.vtf"
        )
    },
    [PSCustomObject]@{
        Id            = "knife"
        Aliases       = @("knife", "uiu-knife", "fbi-knife")
        Weapon        = "UIU 渗透者爪子刀"
        Edition       = "印花集"
        Zip           = "fbi-knife-printstream.zip"
        Gma           = "fbi-knife-printstream.gma"
        AddonFolder   = "UIU渗透者爪子刀 印花集"
        ExpectedFiles = @(
            "materials/models/all_scp_models/fbi/weapons/karam.vmt",
            "materials/models/all_scp_models/fbi/weapons/karam.vtf"
        )
        OverrideFiles = @(
            "materials/models/all_scp_models/fbi/weapons/karam.vmt",
            "materials/models/all_scp_models/fbi/weapons/karam.vtf"
        )
    }
)

function Find-GModAddonsDir {
    $candidates = New-Object System.Collections.Generic.List[string]
    $steamRoots = New-Object System.Collections.Generic.List[string]

    foreach ($regPath in @("HKCU:\Software\Valve\Steam", "HKLM:\SOFTWARE\WOW6432Node\Valve\Steam", "HKLM:\SOFTWARE\Valve\Steam")) {
        if (Test-Path $regPath) {
            $props = Get-ItemProperty -Path $regPath -ErrorAction SilentlyContinue
            foreach ($propName in @("SteamPath", "InstallPath")) {
                if ($props.PSObject.Properties[$propName] -and -not [string]::IsNullOrWhiteSpace($props.$propName)) {
                    $p = $props.$propName.Replace('/', '\')
                    if (-not $steamRoots.Contains($p)) { $steamRoots.Add($p) }
                }
            }
        }
    }

    foreach ($common in @("C:\Program Files (x86)\Steam", "C:\Steam", "D:\Steam", "D:\SteamLibrary", "E:\SteamLibrary")) {
        if ((Test-Path $common) -and (-not $steamRoots.Contains($common))) {
            $steamRoots.Add($common)
        }
    }

    foreach ($root in @($steamRoots)) {
        $candidates.Add((Join-Path $root "steamapps\common\GarrysMod\garrysmod\addons"))
        $vdf = Join-Path $root "steamapps\libraryfolders.vdf"
        if (Test-Path -LiteralPath $vdf) {
            foreach ($line in (Get-Content -LiteralPath $vdf -ErrorAction SilentlyContinue)) {
                if ($line -match '"path"\s+"([^"]+)"') {
                    $libPath = $matches[1] -replace '\\\\', '\'
                    $candidates.Add((Join-Path $libPath "steamapps\common\GarrysMod\garrysmod\addons"))
                }
            }
        }
    }

    foreach ($cand in ($candidates | Select-Object -Unique)) {
        if (Test-Path -LiteralPath $cand) {
            return (Resolve-Path -LiteralPath $cand).Path
        }
    }
    return $null
}

function Get-ReleaseDownloadUrl([string]$FileName) {
    if ($Tag -eq "latest") {
        return "https://github.com/$Repo/releases/latest/download/$FileName"
    }
    return "https://github.com/$Repo/releases/download/$Tag/$FileName"
}

function Test-GModRunning {
    $procs = Get-Process -Name "gmod", "hl2" -ErrorAction SilentlyContinue
    return ($null -ne $procs -and @($procs).Count -gt 0)
}

function Read-NullTerminatedUtf8([System.IO.BinaryReader]$Reader) {
    $bytes = New-Object System.Collections.Generic.List[byte]
    while ($Reader.BaseStream.Position -lt $Reader.BaseStream.Length) {
        $b = $Reader.ReadByte()
        if ($b -eq 0) { break }
        $bytes.Add($b)
    }
    return [System.Text.Encoding]::UTF8.GetString($bytes.ToArray())
}

function Read-GmaFileList([string]$GmaPath) {
    $fs = $null
    $br = $null
    try {
        $fs = [System.IO.File]::OpenRead($GmaPath)
        if ($fs.Length -lt 32) { return $null }
        $br = New-Object System.IO.BinaryReader($fs)
        $magic = [System.Text.Encoding]::ASCII.GetString($br.ReadBytes(4))
        if ($magic -ne "GMAD") { return $null }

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

        $files = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
        while ($fs.Position -lt $fs.Length) {
            $fileNum = $br.ReadUInt32()
            if ($fileNum -eq 0) { break }
            $relPath = (Read-NullTerminatedUtf8 $br).Replace('\', '/')
            [void]$br.ReadInt64() # File size
            [void]$br.ReadUInt32() # CRC32
            [void]$files.Add($relPath)
        }
        return [PSCustomObject]@{
            Version = $ver
            Name    = $addonName
            Files   = $files
        }
    } catch {
        return $null
    } finally {
        if ($null -ne $br) { $br.Dispose() }
        if ($null -ne $fs) { $fs.Dispose() }
    }
}

function Find-TargetConflicts([string]$AddonsPath, [object[]]$SelectedItems) {
    $results = @()
    if (-not (Test-Path -LiteralPath $AddonsPath)) { return $results }

    $dirs = @(Get-ChildItem -LiteralPath $AddonsPath -Directory -ErrorAction SilentlyContinue)
    $gmas = @(Get-ChildItem -LiteralPath $AddonsPath -File -Filter "*.gma" -ErrorAction SilentlyContinue)

    $gmaCache = @{}
    foreach ($g in $gmas) {
        $info = Read-GmaFileList -GmaPath $g.FullName
        if ($null -ne $info) {
            $gmaCache[$g.FullName] = $info
        }
    }

    foreach ($item in $SelectedItems) {
        # 扫描解包目录
        foreach ($d in $dirs) {
            $matched = @()
            foreach ($rel in $item.OverrideFiles) {
                $checkPath = Join-Path $d.FullName ($rel.Replace('/', '\'))
                if (Test-Path -LiteralPath $checkPath) {
                    $matched += $rel
                }
            }
            if ($matched.Count -gt 0) {
                $isOwn = $d.Name.Equals($item.AddonFolder, [System.StringComparison]::OrdinalIgnoreCase)
                $results += [PSCustomObject]@{
                    PackId     = $item.Id
                    Weapon     = $item.Weapon
                    Kind       = "目录"
                    EntryName  = $d.Name
                    FullPath   = $d.FullName
                    MatchCount = $matched.Count
                    SamplePath = $matched[0]
                    IsCurrent  = $isOwn
                }
            }
        }

        # 扫描 GMA 文件
        foreach ($g in $gmas) {
            if (-not $gmaCache.ContainsKey($g.FullName)) { continue }
            $fileSet = $gmaCache[$g.FullName].Files
            $matched = @()
            foreach ($rel in $item.OverrideFiles) {
                if ($fileSet.Contains($rel)) {
                    $matched += $rel
                }
            }
            if ($matched.Count -gt 0) {
                $isOwn = $g.Name.Equals($item.Gma, [System.StringComparison]::OrdinalIgnoreCase)
                $results += [PSCustomObject]@{
                    PackId     = $item.Id
                    Weapon     = $item.Weapon
                    Kind       = "GMA"
                    EntryName  = $g.Name
                    FullPath   = $g.FullName
                    MatchCount = $matched.Count
                    SamplePath = $matched[0]
                    IsCurrent  = $isOwn
                }
            }
        }
    }
    return $results
}

function Resolve-SelectedPacks([string[]]$RawPacks, [bool]$IsUninstallMode) {
    $tokens = @()
    foreach ($p in $RawPacks) {
        if (-not [string]::IsNullOrWhiteSpace($p)) {
            $tokens += ($p -split '[,\s]+' | Where-Object { $_ -ne '' })
        }
    }

    if ($tokens.Count -eq 0) {
        Write-Host ""
        if ($IsUninstallMode) {
            Write-Host "请选择要卸载的枪械印花集涂装：" -ForegroundColor Cyan
        } else {
            Write-Host ("请选择要安装的枪械印花集涂装（当前格式：{0}）：" -f $Format.ToUpperInvariant()) -ForegroundColor Cyan
        }
        for ($i = 0; $i -lt $Catalog.Count; $i++) {
            Write-Host ("  [{0}] {1} · {2} ({3})" -f ($i + 1), $Catalog[$i].Weapon, $Catalog[$i].Edition, $Catalog[$i].Id)
        }
        Write-Host ("  [A] 全部 {0} 款" -f $Catalog.Count)
        Write-Host "  [Q] 退出"
        $choice = Read-Host "输入编号（可多选，如 1,3 或 A）"
        if ([string]::IsNullOrWhiteSpace($choice) -or $choice.Trim().ToUpperInvariant() -eq "Q") {
            return @()
        }
        $tokens = $choice -split '[,\s]+' | Where-Object { $_ -ne '' }
    }

    $selected = @()
    $seenIds = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($t in $tokens) {
        $norm = $t.Trim().ToLowerInvariant()
        if ($norm -eq "all" -or $norm -eq "a") {
            return @($Catalog)
        }
        if ($norm -match '^[1-9]$') {
            $idx = [int]$norm - 1
            if ($idx -ge 0 -and $idx -lt $Catalog.Count) {
                $item = $Catalog[$idx]
                if ($seenIds.Add($item.Id)) { $selected += $item }
                continue
            }
            throw "编号超出范围：$t（可选 1-$($Catalog.Count) 或 A）"
        }
        $match = $Catalog | Where-Object { $_.Aliases -contains $norm } | Select-Object -First 1
        if ($null -eq $match) {
            throw "未知的涂装标识：$t（可选：deagle, sq300, famas, ak27, knife, all）"
        }
        if ($seenIds.Add($match.Id)) { $selected += $match }
    }
    return @($selected)
}

function Extract-AddonFolder([string]$ZipPath, [string]$DestAddonsDir, [string]$ExpectedFolderName) {
    $zip = [System.IO.Compression.ZipFile]::OpenRead($ZipPath)
    try {
        $roots = @(
            $zip.Entries | Where-Object { $_.FullName -notmatch '/$' } | ForEach-Object {
                $norm = $_.FullName.Replace('\', '/')
                $parts = $norm -split '/'
                if ($parts.Length -ge 2 -and ($parts[1] -eq 'materials' -or $parts[1] -eq 'models' -or $parts[1] -eq 'addon.json')) {
                    $parts[0]
                }
            } | Sort-Object -Unique
        )

        $addonRoot = $roots | Where-Object { $_.Equals($ExpectedFolderName, [System.StringComparison]::OrdinalIgnoreCase) } | Select-Object -First 1
        if ([string]::IsNullOrWhiteSpace($addonRoot) -and $roots.Count -eq 1) {
            $addonRoot = $roots[0]
        }
        if ([string]::IsNullOrWhiteSpace($addonRoot)) {
            throw "压缩包中未检测到目标 addon 目录 '$ExpectedFolderName'：$ZipPath"
        }

        $targetDir = Join-Path $DestAddonsDir $addonRoot
        if (Test-Path -LiteralPath $targetDir) {
            Remove-Item -LiteralPath $targetDir -Recurse -Force
        }
        New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

        $prefix = "$addonRoot/"
        foreach ($entry in $zip.Entries) {
            $norm = $entry.FullName.Replace('\', '/')
            if (-not $norm.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) { continue }
            if ($norm.EndsWith('/')) { continue }

            $rel = $norm.Substring($prefix.Length).Replace('/', '\')
            $outFile = Join-Path $targetDir $rel
            $outParent = Split-Path -Path $outFile -Parent
            if (-not (Test-Path -LiteralPath $outParent)) {
                New-Item -ItemType Directory -Force -Path $outParent | Out-Null
            }
            [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $outFile, $true)
        }
        return $targetDir
    } finally {
        $zip.Dispose()
    }
}

# --- 主流程 ---

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  RXSend / MIO 枪械印花集美化包管理工具" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

if ([string]::IsNullOrWhiteSpace($AddonsDir)) {
    $AddonsDir = Find-GModAddonsDir
    if ([string]::IsNullOrWhiteSpace($AddonsDir)) {
        Write-Host "[WARN] 未能自动检测到 GarrysMod\garrysmod\addons 目录。" -ForegroundColor Yellow
        $AddonsDir = Read-Host "请手动输入 GarrysMod\garrysmod\addons 完整路径"
    }
}

if (-not (Test-Path -LiteralPath $AddonsDir)) {
    Write-Error "指定的 addons 目录不存在：$AddonsDir"
    exit 1
}
$AddonsDir = (Resolve-Path -LiteralPath $AddonsDir).Path
Write-Host "[INFO] 目标 addons 目录：$AddonsDir" -ForegroundColor Green

if ($CheckConflicts) {
    Write-Host ""
    Write-Host "=== 扫描沙漠之鹰 / SQ300 / 法玛斯同路径涂装（目录 + GMA） ===" -ForegroundColor White
    $found = @(Find-TargetConflicts -AddonsPath $AddonsDir -SelectedItems $Catalog)
    if ($found.Count -eq 0) {
        Write-Host "  [OK] 当前 addons 目录中未发现覆盖沙漠之鹰 / SQ300 / 法玛斯材质的目录或 .gma。" -ForegroundColor Green
    } else {
        foreach ($f in $found) {
            if ($f.IsCurrent) {
                $tagLabel = "[本合集/$($f.Kind)]"
                $color = "Cyan"
            } else {
                $tagLabel = "[潜在冲突/$($f.Kind)]"
                $color = "Yellow"
            }
            Write-Host ("  {0} {1} -> {2} (匹配 {3} 个材质，如 {4})" -f $tagLabel, $f.Weapon, $f.EntryName, $f.MatchCount, $f.SamplePath) -ForegroundColor $color
        }

        # 检查是否对同一把枪同时装了多个来源（例如同时装了目录版和 GMA 版）
        $byWeapon = $found | Group-Object PackId
        foreach ($grp in $byWeapon) {
            if ($grp.Count -gt 1) {
                $weaponName = $grp.Group[0].Weapon
                $names = ($grp.Group | ForEach-Object { "$($_.EntryName)($($_.Kind))" }) -join ", "
                Write-Host ("  [WARN] {0} 检测到 {1} 份并存涂装，建议只保留 1 份：{2}" -f $weaponName, $grp.Count, $names) -ForegroundColor Red
            }
        }
    }
    exit 0
}

if ((Test-GModRunning) -and (-not $Force)) {
    Write-Host "[WARN] 检测到 Garry's Mod 正在运行，请先彻底退出游戏再安装或卸载（如确认忽略可附加 -Force）。" -ForegroundColor Red
    exit 1
}

$Selected = @(Resolve-SelectedPacks -RawPacks $Packs -IsUninstallMode ([bool]$Uninstall))
if ($Selected.Count -eq 0) {
    Write-Host "未选择任何涂装包，已退出。" -ForegroundColor Yellow
    exit 0
}

if ($Uninstall) {
    Write-Host ""
    Write-Host "=== 卸载所选印花集涂装 ===" -ForegroundColor White
    foreach ($item in $Selected) {
        $removedAny = $false
        $dirPath = Join-Path $AddonsDir $item.AddonFolder
        $gmaPath = Join-Path $AddonsDir $item.Gma

        if (Test-Path -LiteralPath $dirPath) {
            Remove-Item -LiteralPath $dirPath -Recurse -Force
            Write-Host "  [OK] 已移除目录版：$($item.AddonFolder) ($($item.Weapon))" -ForegroundColor Green
            $removedAny = $true
        }
        if (Test-Path -LiteralPath $gmaPath) {
            Remove-Item -LiteralPath $gmaPath -Force
            Write-Host "  [OK] 已移除 GMA 版：$($item.Gma) ($($item.Weapon))" -ForegroundColor Green
            $removedAny = $true
        }
        if (-not $removedAny) {
            Write-Host "  [--] 未安装：$($item.Weapon) · $($item.Edition)" -ForegroundColor DarkGray
        }
    }
    Write-Host ""
    Write-Host "卸载完成。重新启动 Garry's Mod 生效。" -ForegroundColor Green
    exit 0
}

# 安装前检测非本合集的同路径涂装冲突（目录 + GMA）
$conflicts = @(Find-TargetConflicts -AddonsPath $AddonsDir -SelectedItems $Selected | Where-Object { -not $_.IsCurrent })
if ($conflicts.Count -gt 0) {
    Write-Host ""
    Write-Host "[WARN] 检测到以下旧涂装 / 其他 addon 覆盖了相同的武器材质路径：" -ForegroundColor Yellow
    foreach ($c in $conflicts) {
        Write-Host ("  - {0} [{1}]: {2} (如 {3})" -f $c.Weapon, $c.Kind, $c.EntryName, $c.SamplePath) -ForegroundColor Yellow
    }
    if (-not $Force) {
        Write-Host "建议先移出上述冲突包再安装，或附加 -Force 继续。" -ForegroundColor Yellow
        exit 1
    }
}

$TempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("rxsend-printstream-" + [Guid]::NewGuid().ToString("N").Substring(0, 8))
New-Item -ItemType Directory -Force -Path $TempDir | Out-Null

try {
    $ExpectedHashes = @{}
    if (-not $SkipVerify) {
        $sumsPath = if (-not [string]::IsNullOrWhiteSpace($LocalDir)) {
            Join-Path $LocalDir "SHA256SUMS.txt"
        } else {
            $dlSums = Join-Path $TempDir "SHA256SUMS.txt"
            Write-Host "[INFO] 下载校验清单 SHA256SUMS.txt..." -ForegroundColor Cyan
            Invoke-WebRequest -Uri (Get-ReleaseDownloadUrl "SHA256SUMS.txt") -OutFile $dlSums -UseBasicParsing
            $dlSums
        }

        if (Test-Path -LiteralPath $sumsPath) {
            foreach ($line in (Get-Content -LiteralPath $sumsPath -Encoding UTF8)) {
                if ($line -match '^\s*([0-9a-fA-F]{64})\s+\*?(.+?)\s*$') {
                    $ExpectedHashes[$matches[2].Trim()] = $matches[1].ToLowerInvariant()
                }
            }
        } else {
            Write-Warning "未找到 SHA256SUMS.txt，将跳过哈希核对。"
        }
    }

    $VerifiedFiles = New-Object 'System.Collections.Generic.HashSet[string]' ([System.StringComparer]::OrdinalIgnoreCase)

    foreach ($item in $Selected) {
        Write-Host ""
        Write-Host ("=== 安装 {0} · {1} ({2}) ===" -f $item.Weapon, $item.Edition, $Format.ToUpperInvariant()) -ForegroundColor White

        if ($Format -eq "zip") {
            $assetName = $item.Zip
            $sourceZip = ""

            if (-not [string]::IsNullOrWhiteSpace($LocalDir)) {
                $localSingle = Join-Path $LocalDir $item.Zip
                $localColl   = Join-Path $LocalDir $CollectionZip
                if (Test-Path -LiteralPath $localSingle) {
                    $sourceZip = $localSingle
                    $assetName = $item.Zip
                } elseif (Test-Path -LiteralPath $localColl) {
                    $sourceZip = $localColl
                    $assetName = $CollectionZip
                    Write-Host "  [本地] 使用合集包：$CollectionZip" -ForegroundColor Cyan
                } else {
                    throw "本地目录中未找到 $($item.Zip) 或 $CollectionZip"
                }
            } else {
                $dlZip = Join-Path $TempDir $item.Zip
                $url = Get-ReleaseDownloadUrl $item.Zip
                Write-Host "  [下载] $url" -ForegroundColor Cyan
                Invoke-WebRequest -Uri $url -OutFile $dlZip -UseBasicParsing
                $sourceZip = $dlZip
            }

            if ((-not $SkipVerify) -and $ExpectedHashes.ContainsKey($assetName) -and $VerifiedFiles.Add($sourceZip)) {
                $actual = (Get-FileHash -LiteralPath $sourceZip -Algorithm SHA256).Hash.ToLowerInvariant()
                if ($actual -ne $ExpectedHashes[$assetName]) {
                    throw "$assetName SHA-256 校验失败！期望 $($ExpectedHashes[$assetName])，实际 $actual"
                }
                Write-Host "  [校验] SHA-256 通过 ($($actual.Substring(0, 12))...)" -ForegroundColor Green
            }

            # 清理同枪型的本合集 GMA 版，避免双格式并存
            $oldGma = Join-Path $AddonsDir $item.Gma
            if (Test-Path -LiteralPath $oldGma) {
                Remove-Item -LiteralPath $oldGma -Force
                Write-Host "  [清理] 已移除同枪型旧 GMA 版：$($item.Gma)" -ForegroundColor DarkYellow
            }

            $installedPath = Extract-AddonFolder -ZipPath $sourceZip -DestAddonsDir $AddonsDir -ExpectedFolderName $item.AddonFolder
            foreach ($req in $item.ExpectedFiles) {
                $reqPath = Join-Path $installedPath ($req.Replace('/', '\'))
                if (-not (Test-Path -LiteralPath $reqPath)) {
                    throw "解压后缺少预期材质文件：$reqPath"
                }
            }
            Write-Host "  [完成] 已安装目录版至：$installedPath（共校验 $($item.ExpectedFiles.Count) 个材质文件）" -ForegroundColor Green
        } else {
            $assetName = $item.Gma
            $sourceGma = if (-not [string]::IsNullOrWhiteSpace($LocalDir)) {
                $localGma = Join-Path $LocalDir $item.Gma
                if (-not (Test-Path -LiteralPath $localGma)) {
                    throw "本地目录中未找到：$localGma"
                }
                $localGma
            } else {
                $dlGma = Join-Path $TempDir $item.Gma
                $url = Get-ReleaseDownloadUrl $item.Gma
                Write-Host "  [下载] $url" -ForegroundColor Cyan
                Invoke-WebRequest -Uri $url -OutFile $dlGma -UseBasicParsing
                $dlGma
            }

            if ((-not $SkipVerify) -and $ExpectedHashes.ContainsKey($assetName)) {
                $actual = (Get-FileHash -LiteralPath $sourceGma -Algorithm SHA256).Hash.ToLowerInvariant()
                if ($actual -ne $ExpectedHashes[$assetName]) {
                    throw "$assetName SHA-256 校验失败！期望 $($ExpectedHashes[$assetName])，实际 $actual"
                }
                Write-Host "  [校验] SHA-256 通过 ($($actual.Substring(0, 12))...)" -ForegroundColor Green
            }

            $gmaInfo = Read-GmaFileList -GmaPath $sourceGma
            if ($null -eq $gmaInfo) {
                throw "GMA 文件头无效或文件损坏：$sourceGma"
            }
            foreach ($req in $item.ExpectedFiles) {
                if (-not $gmaInfo.Files.Contains($req)) {
                    throw "GMA 缺少预期材质条目：$req"
                }
            }

            # 清理同枪型的本合集目录版，避免双格式并存
            $oldDir = Join-Path $AddonsDir $item.AddonFolder
            if (Test-Path -LiteralPath $oldDir) {
                Remove-Item -LiteralPath $oldDir -Recurse -Force
                Write-Host "  [清理] 已移除同枪型旧目录版：$($item.AddonFolder)" -ForegroundColor DarkYellow
            }

            $destGma = Join-Path $AddonsDir $item.Gma
            Copy-Item -LiteralPath $sourceGma -Destination $destGma -Force
            Write-Host "  [完成] 已安装 GMA 版至：$destGma（共校验 $($item.ExpectedFiles.Count) 个材质条目）" -ForegroundColor Green
        }
    }

    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host "  全部所选涂装安装完成！请重新启动 Garry's Mod 生效。" -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Green
} finally {
    if (Test-Path -LiteralPath $TempDir) {
        Remove-Item -LiteralPath $TempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
