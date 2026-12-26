<div align="center">

# RXSend / MIO 武器印花集美化包合集

**Garry's Mod RXSend / MIO 客户端涂装合集 · 4 枪械（沙漠之鹰、SQ300、法玛斯、AK-27）+ 1 近战（UIU 渗透者爪子刀）**

[![Release](https://img.shields.io/github/v/release/huyuchengnb-rgb/rxsend-printstream-packs?style=flat-square&label=Release)](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/huyuchengnb-rgb/rxsend-printstream-packs/total?style=flat-square&label=Downloads)](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases)
[![Game](https://img.shields.io/badge/Garry's%20Mod-RXSend%20%2F%20MIO-2f81f7?style=flat-square)](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest)
[![Packs](https://img.shields.io/badge/5%20款涂装-零路径冲突%20%7C%20ZIP%20%2F%20GMA-2da44e?style=flat-square)](#-下载与包体总览)

<img src="preview/printstream-showcase-v3.jpg" alt="RXSend / MIO 武器印花集美化包合集预览：沙漠之鹰、SQ300、法玛斯、AK-27 与 UIU 渗透者爪子刀" width="900" />

[下载五款合集 (v1.3.0)](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/rxsend-printstream-collection.zip) ·
[单枪下载](#-下载与包体总览) ·
[游戏预览](#-游戏预览) ·
[安装指南](#-安装指南) ·
[常见问题](#-常见问题) ·
[素材署名](CREDITS.md)

📖 文档：[更新日志](CHANGELOG.md) · [AK-27 安装与改动](docs/ak27-printstream/安装与改动.md) · [AK-27 体积优化对比](docs/ak27-printstream/体积优化对比.md) · [爪子刀安装说明](docs/uiu-knife-printstream/安装与改动.md) · [素材署名](CREDITS.md)

</div>

---

## 简介

本仓库收录面向 **Garry's Mod — RXSend / MIO** 的五款 **印花集（Printstream）** 客户端武器美化包（**4 枪械 + 1 近战**），覆盖 **沙漠之鹰**、**SQ300**、**法玛斯**、**AK-27**（CI 突袭部队战斗专家制式武器 `cw_kk_rx_ak27`）与 **UIU 渗透者爪子刀**（UIU 渗透者 `role.UIU_Clocker` 初始近战 `weapon_fbi_knife`）：

- **纯材质同路径覆盖**：仅替换客户端 `.vtf` / `.vmt` 贴图与材质定义，不修改武器模型、动画、换弹或数值，第一人称与世界模型同步生效。
- **可单选也可全装**：五款涂装各自使用独立的覆盖路径与辅助珠光贴图，**35 个材质文件零路径冲突**，可任意组合安装。
- **ZIP / GMA 双格式发行**：提供超轻量 **五款合集 ZIP（7.67 MB）**、单枪 **ZIP 目录版** 与免解压 **GMA 单文件版**，按需选择。
- **可校验、可一键安装**：全部发布包均附带 [`SHA256SUMS.txt`](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/SHA256SUMS.txt)，仓库内置 Windows 一键安装 / 冲突扫描（同时支持扫描目录与 `.gma`）/ 完整性校验脚本。


### 五款涂装速览

| 枪型 | 适配武器 / 模型 | 主要覆盖部件 | 文件数 | 设计亮点 |
| :--- | :--- | :--- | ---: | :--- |
| **沙漠之鹰**（前段细节版） | 沙鹰（RX Breach Weapons） | 白色滑套、黑色前机匣、握把材质 | 5 | 白滑套下缘细条码 + 虹彩短条，独立陶瓷高光与虹彩贴图 |
| **SQ300**（花纹版） | SQ300 突击步枪 | 上下机匣、弹匣、消音器、机瞄 | 11 | 冷白/石墨黑双色，斜十字与缺角方块几何印花，保留机瞄瞄点 |
| **法玛斯**（细节版） | 法玛斯（FAMAS） | 提把、护木、枪托、弹匣、握把 | 4 | 几何折线与像素格 + 虹彩短条，区分塑料/金属材质高光 |
| **AK-27**（CS2 印花集版） | `cw_kk_rx_ak27`（CI 战斗专家配枪，BO7 Kite） | 上机匣、下机匣、护木、弹匣、枪托、握把 | 13 | 经典 `XX`、描边交叉 X、准星图标、条码与粉彩镭射条，原生分辨率超轻量包体 |
| **UIU 渗透者爪子刀**（印花集） | `weapon_fbi_knife`（UIU 渗透者初始近战，FBI 爪子刀） | `karam` 刀身、刀柄白区与嵌板 | 2 | 珠光白全符号印花（爱心/XX/准星括号/条码）、哑光黑嵌板白印、指环刻度盘与 `$selfillum` 全息弧光 |


---

## 📦 下载与包体总览

> [!TIP]
> **想一次装齐全部涂装？** 直接下载 [**五款合集 `rxsend-printstream-collection.zip`**](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/rxsend-printstream-collection.zip)（压缩仅 **`7.67 MB`** / 解压 `42.09 MB`），内含全部 5 个独立 addon 文件夹与简明安装说明。

| 枪型 | 发行版本 | ZIP 目录版（压缩 / 解压） | GMA 单文件版 | 覆盖材质目录 |
| :--- | :--- | :--- | :--- | :--- |
| **沙漠之鹰** | 前段细节版 | [desert-eagle-printstream.zip](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/desert-eagle-printstream.zip) (`0.92 MB` / `5.40 MB`) | [desert-eagle-printstream.gma](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/desert-eagle-printstream.gma) (`5.40 MB`) | `materials/models/weapons/deserteagle/` |
| **SQ300** | 花纹版 | [sq300-printstream.zip](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/sq300-printstream.zip) (`4.05 MB` / `18.67 MB`) | [sq300-printstream.gma](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/sq300-printstream.gma) (`18.67 MB`) | `materials/models/weapons/sq300/` |
| **法玛斯** | 细节版 | [famas-printstream.zip](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/famas-printstream.zip) (`0.99 MB` / `5.34 MB`) | [famas-printstream.gma](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/famas-printstream.gma) (`5.34 MB`) | `materials/models/weapons/famas/` |
| **AK-27**（`cw_kk_rx_ak27`） | CS2 印花集版 | [ak27-printstream.zip](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/ak27-printstream.zip) (`1.08 MB` / `7.34 MB`) | [ak27-printstream.gma](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/ak27-printstream.gma) (`7.34 MB`) | `materials/bo7/kite/` |
| **UIU 渗透者爪子刀**（近战） | 印花集 | [fbi-knife-printstream.zip](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/fbi-knife-printstream.zip) (`0.62 MB` / `5.33 MB`) | [fbi-knife-printstream.gma](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/fbi-knife-printstream.gma) (`5.33 MB`) | `materials/models/all_scp_models/fbi/weapons/` |

**ZIP 目录版与 GMA 版如何选择？**
- **ZIP 目录版（推荐）**：解压后放入 `addons/` 即可，五款合集压缩后仅 **`7.67 MB`**，方便查看或二次微调材质。
- **GMA 单文件版**：无需解压，直接拖入 `addons/` 即可使用；内容与 ZIP 目录版的材质载荷完全一致。
- **注意**：同一枪型**任选一种格式**，不要把同一把枪的目录版和 `.gma` 同时放进 `addons/`。

> 查看全部发布文件：[Latest Release](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest) · 校验清单：[`SHA256SUMS.txt`](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/SHA256SUMS.txt)

---

## 🖼️ 游戏预览

### 沙漠之鹰 · 前段细节版

白色滑套下缘补充细条码与虹彩短条，黑色前机匣增加分节与边线，配合独立陶瓷高光与虹彩反射贴图（`models/rx_de_ceramic_arc/`）。

![沙漠之鹰前段细节版，GMod 世界模型](preview/desert-eagle-printstream.png)

### SQ300 · 花纹版

冷白和石墨黑双色，机匣两侧加入斜十字、缺角方块与断续线，搭配独立珠光渐变贴图。涂装完整覆盖上下机匣、弹匣与消音器，机械瞄具保留原瞄准点。

![SQ300 花纹版，GMod 三视图](preview/sq300-printstream.png)

### 法玛斯 · 细节版

提把、护木、枪托、握把和弹匣加入折线、斜纹、像素格与虹彩短条，枪身顶面同样绘制了独立印花，并区分塑料与金属材质高光参数。

![法玛斯细节版，GMod 三视图](preview/famas-printstream.png)


### AK-27 · CS2 印花集版（CI 突袭部队战斗专家配枪）

适配 `cw_kk_rx_ak27`（`role.Chaos_Raid_Specialist` 制式武器，BO7 Kite 模型），同样配发给 CI 护送小组指挥官与 GRU-CI 支援指挥官。珍珠白防尘盖配经典 `XX`、描边交叉 X、准星图标与 3 道粉彩镭射条，下机匣与握把采用碳黑撞色，弹匣、护木、枪托侧面同步覆盖，自带珠光高光反射。

![AK-27 印花集，GMod 三视图](preview/ak27-printstream.jpg)

完整细节、配件/职业影响范围与包体瘦身记录： [安装与改动说明](docs/ak27-printstream/安装与改动.md) · [体积优化对比](docs/ak27-printstream/体积优化对比.md) · [第一人称实拍](docs/ak27-printstream/preview/handheld.jpg)


### UIU 渗透者爪子刀 · 印花集（近战）

适配 UIU 渗透者（`role.UIU_Clocker`）初始近战 `weapon_fbi_knife`（FBI 爪子刀，不是暗面的 CK-101）。珠光白刀身配石墨黑几何符号、斜切爱心、条码与全息彩条，指环做成刻度盘样式，全息部位通过 `$selfillum` 呈现柔和自发光。正反符号镜像一致，无文字朝向问题。

![UIU 渗透者爪子刀印花集侧视图](docs/uiu-knife-printstream/preview/side-a.jpg)

![UIU 渗透者爪子刀印花集 GMod 引擎世界模型实拍](docs/uiu-knife-printstream/preview/world-engine.jpg)

详细覆盖文件、与暗面刀的关系与验证记录：[爪子刀安装与改动说明](docs/uiu-knife-printstream/安装与改动.md)

---

## 🛠️ 安装指南

> [!IMPORTANT]
> 安装、换版或卸载前，请先**彻底退出 Garry's Mod**。如果之前装过同一枪型的旧版涂装文件夹或 `.gma`，请先将其移出 `garrysmod/addons/`，避免同路径覆盖冲突；同一枪型切勿同时保留目录版和 `.gma`。

### 前置依赖

本合集仅提供材质替换文件，运行时需要挂载对应的原版 RX 武器/材质内容包与共享资源（正常进服通常已自动订阅）：

- [RX Breach Weapons](https://steamcommunity.com/sharedfiles/filedetails/?id=3432043114) — 沙漠之鹰、SQ300、法玛斯的模型、动画与基础法线贴图
- [Weapon Material Content](https://steamcommunity.com/sharedfiles/filedetails/?id=3400209684)（`3400209684`，`[RXSEND Content]Weapon Material Content`）— **AK-27** 的 BO7 Kite 模型与基础材质运行依赖
- [RX Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871) — SQ300 机械瞄具沿用的共享高光贴图，以及 **UIU 渗透者爪子刀** 的模型与 `karam` / `knives_shared` 原材质依赖

### 方式一：Windows 一键脚本安装（推荐）

仓库自带零依赖 PowerShell 脚本 [`scripts/install-printstream-packs.ps1`](scripts/install-printstream-packs.ps1)，可自动识别 Steam 下的 `GarrysMod\garrysmod\addons` 路径、扫描目录与 `.gma` 中的同路径旧涂装冲突、下载发布包、校验 SHA-256 并按正确层级安装：

```powershell
# 克隆或下载仓库后，在仓库根目录执行：
# 1. 交互式选择要安装的涂装包
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1

# 2. 一键安装全部 5 款涂装（4 枪 + 1 刀）（默认安装 ZIP 目录版，体积最小）
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs all

# 3. 仅安装指定武器（可选：deagle, sq300, famas, ak27, knife）
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs deagle,famas

# 安装 AK-27 单包：
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs ak27

# 安装 UIU 渗透者爪子刀单包（可选别名：knife, uiu-knife, fbi-knife）：
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs knife

# 4. 安装为 GMA 单文件版（自动清理同枪型的旧目录版避免双格式冲突）
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs all -Format gma

# 5. 使用已下载到本地的发布目录离线安装（支持单包 ZIP/GMA 或五款合集 ZIP）
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs all -LocalDir "D:\Downloads\printstream"

# 6. 仅检测当前 addons 目录中的同路径枪械涂装冲突（同时扫描目录与 .gma）
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -CheckConflicts

# 7. 一键卸载全部或指定印花集涂装（同时清理目录版与 GMA 版）
powershell -ExecutionPolicy Bypass -File .\scripts\install-printstream-packs.ps1 -Packs all -Uninstall
```

### 方式二：手动下载与安装

1. 从上方表格或 [Releases 页面](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest) 下载 **五款合集 ZIP**、单包 **ZIP** 或单包 **GMA**。
2. **若使用 ZIP（目录版）**：解压后，将里面包含 `addon.json` 和 `materials/` 的涂装文件夹放进 `GarrysMod/garrysmod/addons/`（不要把合集根目录的 `安装说明.txt` 放入 `addons/`，也不要多套一层外层目录）。确认层级如下：

```text
GarrysMod/
└─ garrysmod/
   └─ addons/
      ├─ 沙漠之鹰印花集/
      │  ├─ addon.json
      │  └─ materials/
      ├─ SQ300 印花集 花纹版/
      │  ├─ addon.json
      │  └─ materials/
      ├─ 法玛斯印花集 细节版/
      │  ├─ addon.json
      │  └─ materials/
      ├─ AK-27 印花集/
      │  ├─ addon.json
      │  └─ materials/
      └─ UIU渗透者爪子刀 印花集/
         ├─ addon.json
         └─ materials/
```

3. **若使用 GMA（单文件版）**：直接将所选 `.gma` 文件放进 `GarrysMod/garrysmod/addons/` 根目录即可。
4. 重新启动 Garry's Mod 生效。卸载时退出游戏，移出对应涂装文件夹或 `.gma` 后重启。

---

## 🔍 单包材质与覆盖路径

<details>
<summary><strong>沙漠之鹰 · 前段细节版（5 个材质文件）</strong></summary>

- **Addon 文件夹 / GMA**：`沙漠之鹰印花集` / `desert-eagle-printstream.gma`
- **覆盖原武器材质**：
  - `materials/models/weapons/deserteagle/de-d.vtf`（漫反射贴图）
  - `materials/models/weapons/deserteagle/deagle.vmt`（滑套与枪身材质）
  - `materials/models/weapons/deserteagle/grip.vmt`（握把材质）
- **独立辅助贴图**：
  - `materials/models/rx_de_ceramic_arc/coating_exponent.vtf`
  - `materials/models/rx_de_ceramic_arc/coating_specular.vtf`
- **说明**：复用原版法线贴图 `models/weapons/deserteagle/de-n`，不改动模型与动作。

</details>

<details>
<summary><strong>SQ300 · 花纹版（11 个材质文件）</strong></summary>

- **Addon 文件夹 / GMA**：`SQ300 印花集 花纹版` / `sq300-printstream.gma`
- **覆盖原武器材质**：
  - `materials/models/weapons/sq300/upper.vmt`、`upper.vtf`、`upper_norm.vtf`（上机匣）
  - `materials/models/weapons/sq300/lower.vmt`、`lower.vtf`、`lower_norm.vtf`（下机匣、弹匣与握把）
  - `materials/models/weapons/sq300/silencer.vmt`、`silencer.vtf`（消音器，复用原版 `silencer_norm`）
  - `materials/models/weapons/sq300/sight.vtf`、`sight_norm.vtf`（机械瞄具，保留原瞄准点并沿用原版 `sight.vmt` 及 Breach Characters 共享贴图）
- **独立辅助贴图**：
  - `materials/models/rx_sq300_printstream/pearl_spread.vtf`
- **说明**：不改动模型、挂点与动作。

</details>

<details>
<summary><strong>法玛斯 · 细节版（4 个材质文件）</strong></summary>

- **Addon 文件夹 / GMA**：`法玛斯印花集 细节版` / `famas-printstream.gma`
- **覆盖原武器材质**：
  - `materials/models/weapons/famas/famas_diff.vtf`（漫反射贴图）
  - `materials/models/weapons/famas/famas_diff.vmt`（主枪身材质）
  - `materials/models/weapons/famas/famas_diff_metal.vmt`（金属部件材质）
- **独立辅助贴图**：
  - `materials/models/rx_famas_printstream/pearl_spread.vtf`
- **说明**：复用原版法线贴图 `models/weapons/famas/famas_norm`，不改动模型与动作。

</details>


<details>
<summary><strong>AK-27 · CS2 印花集版（13 个材质文件）</strong></summary>

- **Addon 文件夹 / GMA**：`AK-27 印花集` / `ak27-printstream.gma`（发行 ZIP 文件名为 `ak27-printstream.zip`）
- **覆盖原武器材质（`materials/bo7/kite/`）**：
  - 上机匣 `kite_rec_1.vmt` + `kite_rec_1_rgb.vtf`；下机匣 `kite_rec_2.vmt` + `kite_rec_2_rgb.vtf`
  - 护木外壳 `bar/kite_b_d_hg.vmt` + `bar/kite_b_d_hg_rgb.vtf`
  - 弹匣 `mag/kite_m_d.vmt` + `mag/kite_m_d_rgb.vtf`；枪托 `sto/kite_s_d.vmt` + `sto/kite_s_d_rgb.vtf`；握把 `psg/kite_p_l.vmt` + `psg/kite_p_l_rgb.vtf`
- **独立辅助贴图**：
  - `materials/models/rx_kite_printstream/pearl_spread.vtf`（64×64 珠光高光查找图）
- **说明**：保留原包 `_n` 法线贴图；机瞄、枪管段、枪口、子弹与可选瞄具/消音器/下挂配件保持原版。同枪型使用者 CI 护送小组指挥官、GRU-CI 支援指挥官也会看到此涂装。

</details>


<details>
<summary><strong>UIU 渗透者爪子刀 · 印花集（2 个材质文件）</strong></summary>

- **Addon 文件夹 / GMA**：`UIU渗透者爪子刀 印花集` / `fbi-knife-printstream.gma`（发行 ZIP 文件名为 `fbi-knife-printstream.zip`）
- **覆盖原武器材质**：
  - `materials/models/all_scp_models/fbi/weapons/karam.vtf`（1024×1024 RGBA8888 底色与自发光遮罩 alpha）
  - `materials/models/all_scp_models/fbi/weapons/karam.vmt`（原材质定义 + `$selfillum 1`）
- **说明**：复用原包 `knives_shared.vmt`、原法线、AO 与 phong 指数贴图，不改动模型与动作；不覆盖暗面用的 `knife_karambit` 材质，两者可共存。如手持其他同样使用 `karam` 材质的刀具或掉落刀，也会同步显示这套涂装。

</details>

---

## ✅ 验证范围与完整性校验

- **包体与载荷校验**：本次 v1.3.0 发行已通过 `scripts/verify-release.ps1` 核对全部 11 个发布包（5 个单包 ZIP、5 个单包 GMA、1 个五款合集 ZIP）的 SHA-256 哈希、GMAD v3 文件头与材质载荷一致性，确认五款涂装共计 35 个材质文件**路径互不重叠**。安装脚本已在临时目录实测五款合集安装、切换格式与卸载。
- **游戏测试边界**：五款涂装均已在独立 Garry's Mod 单人环境中检查第一人称与世界模型表现；**RXSend / MIO 联机服的实际挂载与配件组合效果待服内实测**。如在服内遇到贴图、反光或配件异常，欢迎通过 [Issue 模板](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/issues/new/choose) 附截图反馈。
- **一键离线校验发布文件**：

```powershell
# 将 Release 文件与 SHA256SUMS.txt 下载到同一目录后运行：
powershell -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Dir "<下载目录>"
```

---

## ❓ 常见问题

<details>
<summary><strong>进游戏后枪械还是原版涂装，没有生效？</strong></summary>

请按顺序排查：
1. **检查目录层级**：目录版必须是 `garrysmod/addons/<涂装文件夹>/materials/...`（且该层可见 `addon.json`），不要多嵌套一层外层目录。
2. **检查同路径冲突**：确认 `garrysmod/addons/` 中没有其他同样覆盖 `deserteagle` / `sq300` / `famas` / `bo7/kite` / `all_scp_models/fbi/weapons/karam` 材质的旧涂装文件夹或 `.gma`（可运行 `install-printstream-packs.ps1 -CheckConflicts` 一次扫描所有目录与 `.gma`）。
3. **重启游戏**：在游戏运行时拖入 `addons/` 不会重新加载材质，必须完全退出并重启 GMod。

</details>

<details>
<summary><strong>同一把枪同时装了 ZIP 文件夹和 .gma 会怎么样？</strong></summary>

两者会挂载完全相同的材质覆盖路径，容易导致更新换版时旧版残留覆盖新版。请对同一把枪**只保留其中一种格式**；使用本仓库脚本切换 `-Format zip` / `-Format gma` 时，脚本会自动移除另一种格式对应的旧文件。

</details>

<details>
<summary><strong>出现紫黑格、反光异常或 SQ300 机械瞄具发黑/异常？</strong></summary>

1. 确认已订阅并完整下载 [RX Breach Weapons](https://steamcommunity.com/sharedfiles/filedetails/?id=3432043114)；使用 SQ300 时同时确认已订阅 [RX Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871)；使用 AK-27 时确认已订阅 [Weapon Material Content](https://steamcommunity.com/sharedfiles/filedetails/?id=3400209684)（`3400209684`）；使用 UIU 渗透者爪子刀时确认已订阅 [RX Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871)（`3432036871`）。
2. 确认涂装包内的 `materials/models/rx_*` 辅助贴图目录已完整解压，未被杀毒软件误删或解压中断。
3. 运行 `scripts/verify-release.ps1` 核对下载文件的 SHA-256 与载荷完整性。

</details>

<details>
<summary><strong>安装后会影响其他武器、配件、动作或服务器判定吗？</strong></summary>

不会。五款涂装均为纯客户端材质覆盖，仅替换对应枪型的 `.vtf` / `.vmt` 贴图，不修改模型骨架、动作序列、射速或服务端判定。

</details>

---

## 📜 素材署名与许可说明

本项目是玩家制作的客户端非商业枪械涂装合集。原武器资源、设计参考与第三方素材的权利归各自权利人所有；完整署名与许可边界见 [`CREDITS.md`](CREDITS.md)，版本变更与完整校验值见 [`CHANGELOG.md`](CHANGELOG.md)。

- **原武器与运行依赖**：模型、动画、UV 与基础材质来自 [RX Breach Weapons](https://steamcommunity.com/sharedfiles/filedetails/?id=3432043114)（上传者：随波逐流）；SQ300 机械瞄具沿用 [RX Breach Characters](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871) 共享贴图（UIU 渗透者爪子刀也依赖该内容包的模型与 `karam` 材质）；AK-27 使用 [Weapon Material Content](https://steamcommunity.com/sharedfiles/filedetails/?id=3400209684) 中的 Kite 模型与材质。
- **印花集设计语言**：参考 JTPNZ 的 [M4A1-S | PRINTSTREAM](https://steamcommunity.com/sharedfiles/filedetails/?id=2111422399) 与 [Desert Eagle | PRINTSTREAM](https://steamcommunity.com/sharedfiles/filedetails/?id=2117463607)；沙漠之鹰局部印刷元素参考本地供体「m4a1s印花集替换FATE（无瞄具圆框）V1.2」并按沙鹰 UV 重新烘焙。
