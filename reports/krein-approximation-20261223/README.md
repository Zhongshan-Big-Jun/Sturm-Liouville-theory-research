# A13–A15 的原始文本与独立复核

[三个定量问题](../../results/krein-approximation/README.md) · [模型、谱与距离公式](../../results/krein-approximation/model.md) · [现行问题地图](../../problems/map.md)

2026-12-23. 本组按**解析研究稿**登记. 每篇有两个独立陈述. 定理 1 的来源是《Sturm–Liouville 谱理论与左定空间》[第一版校订本 v1.0.1](https://github.com/xsoc1/sl-spectral-theory-lecture-notes/releases/tag/2026-12-23-v1.0.1). 定理 2 对应同日未刊研究报告《三项定量结果的发表价值》的一个推论. 下表的原件包含与证明有关的原始 TeX 段落, 标明版本、页码和行号. 研究稿补齐了共同模型和中间估计, 可直接按本仓的记号阅读.

| 原件对照 | 讲义与本仓定理 1 | 报告与本仓定理 2 |
| --- | --- | --- |
| [隔项保留](sources/A13.md) | §20.6.5, 引理 20.6 和命题 20.2 → [A13](../../results/krein-approximation/A13.md) | §§2.3–2.4, 推论 1 和超临界公式 → A13-Limit |
| [保持初段](sources/A14.md) | §20.7, 引理 20.7 和定理 20.7–20.8 → [A14](../../results/krein-approximation/A14.md) | §3.3, 推论 2 → A14-Window |
| [等距零点](sources/A15.md) | §19.4.5, 定理 19.3 及习题 19.5 的解答 → [A15](../../results/krein-approximation/A15.md) | §4.3, 推论 3 → A15-Threshold |

## 复核具体检查了什么

- **A13.** 从单项式距离、低频窗到整球算子范数, 检查下界是否能同时利用多个复模态. 精确常数还要重算第一缺项残量的范数, 比较临界截断和与超临界全和.
- **A14.** 逐项检查支撑计数与端点数据. 在同一组基上实现无穷多个节省位置, 还须证明无限维变换有有界逆. 末段估计另查中间次数、取整和见证位置.
- **A15.** 逐项检查复多项式在圆盘内的估计、选择参数的顺序、含端点网格的取整以及临界角间距. 从固定目标过渡到变动截面时, 另核紧性与零迹条件.

每组先由一个独立会话仅读两条数学陈述, 回写定义、量词和边界. 再由另一新会话核对完整证明、共同引理、两份来源和盲读意见. 三组共六个独立审阅会话, 不使用作者会话充任审阅人. 盲读只核对陈述, 不认证推导. 全文复核逐项给出理由, 六条结论均无未处理的退回项.

| 组 | 盲读 | 全文审阅 | 可核对的逐项意见 |
| --- | --- | --- | --- |
| A13 | [陈述](statements/A13.md) · [回读](readbacks/A13.json) | [原封包](packets/A13-r1.zip) · [返回](returns/A13-r1.json) | [A13](reviews/A13.json) · [A13-Limit](reviews/A13-Limit.json) |
| A14 | [陈述](statements/A14.md) · [回读](readbacks/A14.json) | [原封包](packets/A14-r1.zip) · [返回](returns/A14-r1.json) | [A14](reviews/A14.json) · [A14-Window](reviews/A14-Window.json) |
| A15 | [陈述](statements/A15.md) · [回读](readbacks/A15.json) | [原封包](packets/A15-r1.zip) · [返回](returns/A15-r1.json) | [A15](reviews/A15.json) · [A15-Threshold](reviews/A15-Threshold.json) |

## 如何核对版本

原封包按送审时的版本保存. 其中的 `manifest.json` 列出陈述、定位和输入版本; 全文审阅时在 ZIP 之外另附了盲读报告的 `readback` 原文, 可从表中分别查看. 每份逐项意见的 `reason` 给出验算, `inputs` 与 `references` 指向实际原件, `attestation` 绑定封包标识和原始返回字节. 回执采用协调者对原生工具记录的见证; 公开标识区分作者与审阅人, 原始会话身份留在本机. 它不是服务端签名或期刊同行评议.

在本仓根目录, 使用安装的 MathDesk 0.9.1 或兼容版本逐项读取, 例如:

~~~sh
mathdesk result . --evidence A13-Limit
mathdesk brief --project . --claim A15-Threshold --compact
~~~

当前登记核对的是定理陈述、证明、引文和直接前提. 这些解析复核与[仓库原有的四项 Lean 核验](../../formal/README.md)分开; 也不以此作文献优先权判断.
