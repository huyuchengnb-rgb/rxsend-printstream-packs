# 更新日志（Changelog）

本文件记录 RXSend / MIO 枪械印花集美化包合集的发布版本、包体校验值与各单包修订摘要。

---


## [v1.1.0] - 2026-12-26

### 新增 AK-27（CI 突袭部队 战斗专家制式武器）CS2 印花集涂装

新增第四款印花集涂装 **AK-27（`cw_kk_rx_ak27`，菜单名 AK-27，BO7 Kite 模型）**，适配 CI 突袭部队「战斗专家」（`role.Chaos_Raid_Specialist`）以及使用同款配枪的 CI 护送小组指挥官、GRU-CI 支援指挥官。原三款涂装内容保持不变，仍随本次 Release 提供以便 `/releases/latest/download/...` 固定链接和一键安装脚本正常拉取。

### 发布资产与校验清单

| 文件名 | 内容说明 | 格式 | 大小 | SHA-256 |
| :--- | :--- | :--- | ---: | :--- |
| `rxsend-printstream-collection.zip` | 四枪合集（含 4 个独立 addon 目录与安装说明） | ZIP 合集 | 7.04 MB | `a0cbc7ccd0dde0b3eb3f6807ea5c5ffcf8e6ddb068c570bd211e20929da20ef0` |
| `desert-eagle-printstream.zip` | 沙漠之鹰 · 前段细节版 | ZIP 目录版 | 0.92 MB | `5a252a10553f66413dc591c99bdecca768eb9909b2ffdb4233738c8dbae7d020` |
| `desert-eagle-printstream.gma` | 沙漠之鹰 · 前段细节版 | GMA 单文件 | 5.40 MB | `344b29dfcefc942c212ad84d6898273639430f8b29ddd9c91fda4bcc1a8323b1` |
| `sq300-printstream.zip` | SQ300 · 花纹版 | ZIP 目录版 | 4.05 MB | `5c92af07b2be911e037088165686b1cee9c5b3bd33d86471fb4828a0a2ff7975` |
| `sq300-printstream.gma` | SQ300 · 花纹版 | GMA 单文件 | 18.67 MB | `5251c4c24c22d407571ebe10ceb44fdff45e8c529888cb41f3fe6e6c5800a432` |
| `famas-printstream.zip` | 法玛斯 · 细节版 | ZIP 目录版 | 0.99 MB | `1bee7f74a27bac8200ac5b876e2598b9cc94f9d20bfa7a242ff6b77d218a155c` |
| `famas-printstream.gma` | 法玛斯 · 细节版 | GMA 单文件 | 5.34 MB | `acce928b2c1c3f6fd4126a918871abdd6581ef007e46c89b5263279868d81009` |
| `ak27-printstream.zip` | AK-27 · CS2 印花集版 | ZIP 目录版 | 1.08 MB | `a6e39a6537153239f8e6f97f8a3f04b7bd102de26979274cb7176e7c5e84494e` |
| `ak27-printstream.gma` | AK-27 · CS2 印花集版 | GMA 单文件 | 7.34 MB | `5943cc352738116db7f73bf9eb07afc5ffc136d4c14686aa5e5df205bf5f8eb3` |

另有 [`SHA256SUMS.txt`](https://github.com/huyuchengnb-rgb/rxsend-printstream-packs/releases/latest/download/SHA256SUMS.txt) 收录上述全部 9 个归档的校验值。

### 单包亮点与体积优化

- **AK-27 · CS2 印花集版**（13 个材质文件，覆盖 `materials/bo7/kite/` 下 6 个 VMT + 6 张底色 VTF，以及独立珠光高光查找图 `models/rx_kite_printstream/pearl_spread.vtf`）：珍珠白防尘盖配 `XX`、描边交叉 X、准星图标与粉彩镭射条；碳黑下机匣、护木（珠光白配竖向镭射）、白色弯弹匣、珠光白侧面枪托与碳黑配白符号握把；保留原法线细节，机瞄、枪管、枪口与子弹保持原版。
- **原生分辨率瘦身**：AK-27 贴图按原图原生分辨率输出（5 张 1024×1024 + 弹匣 512×1024，DXT5/BC3），单包 GMA 为 `7.34 MB`（早期 2 倍放大版为 `29.34 MB`），单枪 ZIP 仅 `1.08 MB`；四枪合集 ZIP 为 `7.04 MB`。详见 [`docs/ak27-printstream/体积优化对比.md`](docs/ak27-printstream/体积优化对比.md)。
- 详细安装、影响职业与验证记录见 [`docs/ak27-printstream/安装与改动.md`](docs/ak27-printstream/安装与改动.md)。

### 校验与测试范围

- 全部 9 个发布归档均通过 `scripts/verify-release.ps1` 校验：SHA-256、ZIP/GMA 材质载荷一致、四枪合集与单包载荷一致，以及跨包 33 个材质文件**零路径冲突**。
- 安装脚本 `install-printstream-packs.ps1` 已支持 `-Packs ak27` 并更新 `all` 逻辑，已在临时目录完成「合集 ZIP 安装 → 切换 GMA → 一键卸载」实测。
- AK-27 已在独立 Garry's Mod 单人环境中检查第一人称 `idle`/`reload` 与世界模型掉落实体；RXSend / MIO 联机服的实际挂载与配件组合效果待服内实测。

---

## [v1.0.0] - 2026-12-03

### 首个正式版发布

首次发布 **沙漠之鹰（前段细节版）**、**SQ300（花纹版）** 与 **法玛斯（细节版）** 三款印花集客户端枪械涂装，提供 **三枪合集 ZIP**、**单枪 ZIP 目录版** 与 **单枪 GMA 版** 三种下载形式，全部包体纯材质同路径覆盖、零路径冲突。

### 发布资产与校验清单

| 文件名 | 内容说明 | 格式 | 大小 | SHA-256 |
| :--- | :--- | :--- | ---: | :--- |
| `rxsend-printstream-collection.zip` | 三枪合集（含 3 个独立 addon 目录与安装说明） | ZIP 合集 | 5.96 MB | `c18145d399ac8260689204af4fa60375a0393d60f2c720f9fa47e02d0551df69` |
| `desert-eagle-printstream.zip` | 沙漠之鹰 · 前段细节版 | ZIP 目录版 | 0.92 MB | `5a252a10553f66413dc591c99bdecca768eb9909b2ffdb4233738c8dbae7d020` |
| `desert-eagle-printstream.gma` | 沙漠之鹰 · 前段细节版 | GMA 单文件 | 5.40 MB | `344b29dfcefc942c212ad84d6898273639430f8b29ddd9c91fda4bcc1a8323b1` |
| `sq300-printstream.zip` | SQ300 · 花纹版 | ZIP 目录版 | 4.05 MB | `5c92af07b2be911e037088165686b1cee9c5b3bd33d86471fb4828a0a2ff7975` |
| `sq300-printstream.gma` | SQ300 · 花纹版 | GMA 单文件 | 18.67 MB | `5251c4c24c22d407571ebe10ceb44fdff45e8c529888cb41f3fe6e6c5800a432` |
| `famas-printstream.zip` | 法玛斯 · 细节版 | ZIP 目录版 | 0.99 MB | `1bee7f74a27bac8200ac5b876e2598b9cc94f9d20bfa7a242ff6b77d218a155c` |
| `famas-printstream.gma` | 法玛斯 · 细节版 | GMA 单文件 | 5.34 MB | `acce928b2c1c3f6fd4126a918871abdd6581ef007e46c89b5263279868d81009` |

### 单包亮点

- **沙漠之鹰 · 前段细节版**（5 个材质文件）：白色滑套下缘补充细条码与虹彩短条，黑色前机匣增加分节与边线，新增独立陶瓷高光指数与虹彩反射贴图（`models/rx_de_ceramic_arc/`）。
- **SQ300 · 花纹版**（11 个材质文件）：冷白与石墨黑双色配色，覆盖上下机匣、弹匣、消音器与机械瞄具（保留原瞄准点），加入斜十字、缺角方块与断续线印花及独立珠光贴图（`models/rx_sq300_printstream/`）。
- **法玛斯 · 细节版**（4 个材质文件）：提把、护木、枪托、握把、弹匣及枪身顶部均有独立几何与虹彩印花，区分塑料与金属材质高光参数并配套独立珠光贴图（`models/rx_famas_printstream/`）。

### 校验与测试范围

- 全部 7 个发布归档均已完成 SHA-256 校验、ZIP/GMA 材质载荷一致性核对与跨包零路径冲突校验（共 20 个独立材质文件），随包提供 `SHA256SUMS.txt`。
- 三款涂装已在独立 Garry's Mod 单人环境中检查第一人称与世界模型表现；RXSend / MIO 联机服的实际挂载与配件组合效果待实测。
