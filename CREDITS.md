# 素材署名与许可说明（Credits & Licensing）

本仓库为面向 **Garry's Mod（RXSend / MIO）** 的玩家自制客户端枪械涂装美化合集，**仅限非商业交流与个人客户端使用**。

不同组成部分分别适用其各自权利人指定的条款，请勿将单一开源许可证套用到全部二进制贴图或第三方设计资产。

---

## 1. 上游设计参考与供体素材

| 本合集涂装 | 发行版本 | 设计参考 / 供体来源 | 来源链接 | 本合集所作适配改动 |
| :--- | :--- | :--- | :--- | :--- |
| **沙漠之鹰** | 前段细节版 | 外观参考 JTPNZ 的 *Desert Eagle \| PRINTSTREAM*；局部条码、虹彩与印刷图样取自本地供体「m4a1s印花集替换FATE（无瞄具圆框）V1.2」 | [Steam Workshop #2117463607](https://steamcommunity.com/sharedfiles/filedetails/?id=2117463607) | 按原 RX 沙鹰 UV 重新烘焙，白色滑套下缘补细条码与虹彩短条，黑色前机匣补充分节与边线，配套独立陶瓷高光与虹彩反射贴图（`models/rx_de_ceramic_arc/`） |
| **SQ300** | 花纹版 | 印花集设计语言参考 JTPNZ 的 *M4A1-S \| PRINTSTREAM*；底色处理基于原 RX 武器纹理 | [Steam Workshop #2111422399](https://steamcommunity.com/sharedfiles/filedetails/?id=2111422399) | 按 SQ300 原模型 UV 独立绘制冷白/石墨黑双色及几何印花，覆盖上下机匣、弹匣、消音器与机械瞄具（保留原瞄准点），配套独立珠光贴图（`models/rx_sq300_printstream/`） |
| **法玛斯** | 细节版 | 印花集设计语言参考 JTPNZ 的 *M4A1-S \| PRINTSTREAM*；底色处理基于原 RX 武器纹理 | [Steam Workshop #2111422399](https://steamcommunity.com/sharedfiles/filedetails/?id=2111422399) | 按法玛斯原模型 UV 绘制提把、护木、枪托、握把、弹匣与顶部印花细节，调整塑料/金属双材质参数并配套独立珠光贴图（`models/rx_famas_printstream/`） |
| **AK-27** | CS2 印花集版 | 印花集设计语言参考 JTPNZ 的 *M4A1-S / Desert Eagle \| PRINTSTREAM*；图案与底色按模型 UV 原创绘制，无第三方贴图供体截取 | [Steam Workshop #2111422399](https://steamcommunity.com/sharedfiles/filedetails/?id=2111422399) | 按 BO7 Kite 模型与默认四配件 UV 绘制珍珠白/碳黑双色与几何条码/镭射印花，配套独立珠光高光查找图（`models/rx_kite_printstream/`），贴图输出原生分辨率 |
| **UIU 渗透者爪子刀** | 印花集 | 印花集设计语言参考 JTPNZ 的 *M4A1-S / Desert Eagle \| PRINTSTREAM*；全部爱心、XX、准星括号、条码、菱形与全息圆片等矢量图样均按刀身 UV 原创绘制 | [Steam Workshop #2111422399](https://steamcommunity.com/sharedfiles/filedetails/?id=2111422399) | 珠光白全符号图形 + 哑光黑嵌板白印 + 指环刻度盘与全息弧；利用 VTF alpha 配合 `$selfillum 1` 控制全息件自发光，双面镜像一致 |

---

## 2. 运行依赖资源

本合集仅包含适配后的客户端材质文件（`.vtf` / `.vmt`），不包含原版武器模型、动画、音效或共享贴图；运行时需通过 Steam 创意工坊挂载以下原版资源（正常进入 RXSend / MIO 服务器通常已自动订阅）：

- **RX Breach Weapons**（工坊上传者：随波逐流）— 原武器模型、动画、UV 与基础材质：[Steam Workshop #3432043114](https://steamcommunity.com/sharedfiles/filedetails/?id=3432043114)
- **RX Breach Characters** — SQ300 机械瞄具继续引用的共享高光与光照贴图，以及 **UIU 渗透者爪子刀** 的模型与 `karam` / `knives_shared` 原材质依赖：[Steam Workshop #3432036871](https://steamcommunity.com/sharedfiles/filedetails/?id=3432036871)
- **Weapon Material Content（[RXSEND Content]Weapon Material Content）** — AK-27 的 BO7 Kite 模型与基础材质运行依赖（本包不复制模型文件，仅覆盖贴图材质）：[Steam Workshop #3400209684](https://steamcommunity.com/sharedfiles/filedetails/?id=3400209684)

---

## 3. 仓库文档与脚本的许可边界

- **贴图、材质与 Release 压缩包 / GMA 资产**：原游戏资源、设计语言与第三方素材的权利归各自权利人所有；再分发或二次修改时，必须完整保留原始署名，并遵守对应来源的非商业及其他使用限制。
- **本仓库内的文档与辅助脚本**（`README.md`、`CHANGELOG.md`、`CREDITS.md`、`scripts/*.ps1`）：允许以非商业方式自由使用、修改与分享，转载或二次引用请注明本仓库来源。

如涉及任何权利人署名修正或下架请求，请提交 Issue 与仓库维护者联系处理。
