<!-- blueprint-project-layout:v1:start -->
# Blueprint v2.2 project layout (highest precedence)

- `blueprint-project.json` is the physical-layout authority.
- Canonical graph, inventory, submissions, and audit history are under `blueprint/`.
- Raw inputs and generated artifacts are under `research/`; disposable work is under `research/work/`.
- Do not run or copy project-local Python tools. Resolve the active plugin's `runtime/blueprintctl.py`, then run `ensure` once and use that gateway.
- Any legacy `statistics/.../tools/...` command in historical records is documentation only and is superseded by this block.
<!-- blueprint-project-layout:v1:end -->

# 研究协作与维护

## 目标与范围

维护 Sturm-Liouville 边值问题的两条长期研究线: 左定空间/正交系及特征值比值/谱隙极值. 区分既有文献, 合作者工作和项目推导. 当前问题编号, 范围, 依赖和未闭合项统一读 [问题地图](problems/map.md); 旧稿读 [逐项替换](reports/closure-20261215/README.md), A13–A15 读[定量逼近](results/krein-approximation/README.md), 接手读 [当前接续](state/README.md). 本文件不另维护逐轮数学状态.

## 每次进入与交付

1. 先读根及适用子目录 AGENTS.md/AGENTS.override.md, [物理布局](blueprint-project.json), [仓库说明](docs/repository-guide.md) 和 [归档规则](docs/archive-policy.md). 检查实际分支, HEAD 与工作树, 保留既有未提交/未跟踪内容.
2. 根据本次用户请求界定动作. 分析请求不授权编辑; 已完成阶段的派发/发布要求按当时范围读取. 本次明确指令优先于冲突的历史授权, 不自动重启旧任务或扩大提交范围.
3. 引用数学结果时读取实际陈述及依赖; 目录/状态标签/最新日期不能替代证明. 本地修改完成后按请求做相称验证, 如实报告失败和未执行项.
4. 每组连贯改动后在本文件留简短有日期的请求/决定/结果摘要, 详细具体对话与操作追加到本机 state/AGENTS_SESSION_LOG.md. 保持原历史前缀字节, 公开时只续写[去私密信息的研究记录](state/updates-202612.md), 不为记录更新再递归记日志.
5. [当前接续](state/README.md) 顶部只呈现当前接续, [current.json](state/current.json) 维持兼容摘要; ID, run, 预算与接收状态必须有实际来源. 无派发的维护任务不伪造 Q-/R- 身份.

## 数学与证据纪律

- 明确对象, 量词, 假设及非平凡推论. 不为闭合结果偷偷加假设, 弱化目标或省略情形. 创意路线可提出, 但标注为猜想/候选.
- 分开登记解析证明, 数值观察, 精确证书, 独立审查, 软件测试, 工具库接收, Blueprint 接收, Lean 和发布. STRICT 只适用于确切陈述及版本; NO_RETURN/超时不构成数学反例.
- 数值优化成功或绝对残差小不建立驻点; 有限样本不证明全参数符号/无限维结论. 证书需有覆盖域, 严格误差及计算到定理的桥.
- 实质研究修补沿现行插件使用作者之外的全新上下文审查, 冻结最小输入, 保存真实调用/完成回执及首次退回. 普通导航维护不制造数学审查/形式化回执.
- 工具卡保存与检索可用不等于自动验收. 错误纠正按原版 issue/version/review/release 机制, 不以手改状态或复制批准标签解除隔离. 格式适配失败记录真实原因.
- 文献与新颖性判断核对实际 primary source 和读取位置; 未找到先例不证明没有先例. 数学理解, 直觉和失败路线分析写在 [项目理解](docs/PROJECT_UNDERSTANDING.md), 保留人的批注, 不改成工作日志.
- 失败路线保留具体障碍, 有效部分和再次研究所需的新条件. 旧误判标为 superseded 并链接修正, 原记录不重写.

## 文件与工程方法

- 被 manifest/hash, 审查, checkpoint, 证书或复现程序绑定的工件保留原路径与字节. 编辑当前文档前检查路径与版本引用; 新版本不能继承旧审查覆盖. 原 byte snapshot 写入已有 [docs/history](docs/history/) 并记录原路径/哈希, 不覆盖旧快照.
- 清理依 [archive-policy](docs/archive-policy.md), 不按年代, mtime, scratch/build 名称或重复字节删除. 保留原始失败日志与编译证据. 日常导航不需复制全部台账, 不大规模移动物理布局.
- canonical 操作只走顶部 gateway; 历史项目内 Blueprint Python 不执行. 普通清点可用 shell/独立临时检查程序. 外部临时工具或仓库放 `F:/tools/`.
- 文档使用英文标点. 新代码用 tab 缩进, 多词函数 snake_case, 多词变量 PascalCase; 适用语言大括号独占行, if/for/while/switch 与左括号不留空格. C++ main 末三句为 cout << endl;, system("pause");, return 0;.
- 源与 PDF 按构建/版本证据核对, 不把旧 PDF 当成新证明阅读版. 不为导航整理重编全仓. [脚本导航](scripts/README.md) 是当前计算/证书/历史入口; 不执行旧一次性补丁来维护状态.
- 只在适用的提交/发布授权下精确暂存, 正常快进推 origin 再 fork, 并读回身份/字节. 历史“全上传”不扩大新的任务范围; 本轮后续“上传”授权仅覆盖本轮整理清单. 强推, 改写历史和破坏性清理另需明确授权.

## 当前证据和工作方式

- 当前问题和优先级见 [30 个编号](problems/map.md), 使用原稿前先读 [替换表](reports/closure-20261215/README.md), 首次退回原因见 [逐稿复审](reports/reaudit-20261215/README.md). 原 research_map.md 与 docs/research-guide.md 绑定旧审查. 2026-12-15 的 problems/README.md 与 state/RESUME.md 还绑定了旧版记录. 这四件均维持字节和路径, 后续导航改现行地图与接续页. 原图的 SOLVED/STRICT 不自动迁移.
- [新 Lean 交付](formal/README.md) 以每一批明确的事实清单为界. 优先调用真实库定理; 仅把外部已确认且缺少可调用等价库结果的引用设为具名公理. 本地缺口、目标、猜想不得作公理. 独立核对完整类型盲读、引文原文、查库及逐项覆盖. 未形式化的解析修订不进已验证包.
- 旧 lean-proof 是历史源和移植候选. 不从旧审批、构建或索引继承验收. 用 `rg '检索词' formal/symbols.tsv` 定位定义; 本机重查命令见 [复查步骤](formal/README.md). 对新材料在原工程外新建输出目录, 不覆盖原回执.
- 以 `git -c core.longpaths=true status --short` 核对现状. 当前详细旧规则、历次决定和授权原文见 本机改版前根记录 `docs/history/rebuild-20261215/AGENTS.md.snapshot`, [会话日志](state/AGENTS_SESSION_LOG.md) 及 [快照清单](docs/history/rebuild-20261215/manifest.json). 历史运行状态、八小时预算与单次发布授权不转为当前任命或预算.

## 2026-12-15 BVE 重构与 B2 试点

用户要求先重构 BVE, 考虑删去旧 Lean 工程、改用受控外引公理并重新审阅证明, 随后确认执行. 本轮决定先备份再切换入口: 旧工程有 253 个未跟踪源码文件且原证据依赖原路径, 故停止沿用旧交付链, 暂不物理删除. 318 个源码及历史配置已建索引. 旧研究图的 27 个编号保留, 原长日志和任务树移入有版本的入口快照.

35 份专题稿逐稿通过 16 份、退修 19 份, 另 7 份综述均退修. Awindow 五稿解析通过. B2 主定理保留, 分段跳跃不能普遍推出 $2/n$ 首项. 单阱全指标比值上界有解析反例, 已隔离对应工具卡. A5/B1/B4 三条局部替换另经独审, 未宣称整稿修完. B2 唯一外部前提 BVE.regular_growth 经来源和查库复审, [本地核验](research/artifacts/B2-20261215/proved/LEAN.json) 为 LEAN_WITH_EXTERNAL_AXIOMS. 单阱反例等暂属解析材料. 接着核对 Bn1-4 的数值反例候选、跳点变分与旧 DD 模型移植; A3 一般情形、A11 收敛侧、B3 全局最优及 ND/G1 仍未闭合. [详细记录与恢复](state/AGENTS_SESSION_LOG.md#2026-12-15-bve-重构与-b2-试点).


## 2026-12-15 修订整合与 GitHub 同步授权

用户要求继续到本轮重构全部完成, 直接删除有必要删除的内容, 随后同步推送 GitHub. 旧工程退出默认构建. 根目录运行 `lake build` 和 `lake env lean formal/Audit.lean`. [旧源码归档](formal/legacy-sources.zip) 保存 318 份原码与 3 份配置; 备份核对后删除 1150 份无引用编译缓存, 有绑定的旧证据不动.

上一段是首轮试点时点. [42 份对应表](reports/closure-20261215/coverage.tsv) 中 16 份按首次复审范围使用, 19 份专题稿与 7 份综述均有后继段落并通过独立解析复核. R=4 下第十二谱隙已有严格可行上界 0.255933600, 排除旧表值为最小值. 移动界面按固定空间质量型处理. [四个 Lean 根](formal/README.md) 已构建、核对闭包和独审: 两个严格根, 两个各用一个外部输入的相对根. 这取代仅 B2 的试点口径. 离散外包到实解及编号仍是解析桥, 不把全部后继稿归入形式化. 原开放问题不因重构关闭.

新的授权限本轮 BVE 改动与配套证据, 正常快进到 origin/main 再 fork/main. 远端是否已更新按 Git 实际读回. [决定与恢复](state/AGENTS_SESSION_LOG.md#2026-12-15-修订整合与发布范围).

## 2026-12-16 MathDesk 原仓适配

用户要求 BVE 原项目与两项长期研究按现有 MathDesk 规范接入. [清单](state/claims.json) 的 45 项包含全部 27 个问题编号, 按现用表定位 42 稿及四个 Lean 根. [首条交接](state/handoffs/00000001-desk-bve-20261216.json) 只记录现况. 115 份登记原件均可读取, 核对了依赖、交付页和代表性导出. 大仓浏览仍为部分索引. 不改原证明、审查结论或 Blueprint, 不重跑 Lean.

后续按问题表、替换表和正式回执维护清单. 只列直接前提, 版本改变用新编号并核对原件, 不批量改旧绑定; 解析与 Lean 范围不一致时分列. 不把旧图的同组或链接当作推导关系. [过程与恢复](state/AGENTS_SESSION_LOG.md#2026-12-16-mathdesk-原仓适配).

## 2026-12-16 MathDesk 命题交付与复核范围

用户要求按短题名、完整数学陈述、证明定位、上下文和 Lean 复核范围统一三仓交付, 预览可关闭. [清单](state/claims.json) 保留 45 个标识, 两项重复核验改作别名后展示 43 项. A8 原首选 Abase-4 是二阶稿; 三阶改按 Awindow-2 第 89 行起取 s=3. B2、单阱反例依赖外引. 第十二隙只核验整数外包, A5/B1/B4 只关联局部更正. 本轮无新数学验收或 Lean 重跑. [细节与检查](state/AGENTS_SESSION_LOG.md#2026-12-16-mathdesk-命题交付与复核范围).

以后用 text 写完整陈述, proof 的 locator 写证明行号或章节, needs 只放直接前提, links 另记所属问题、修订或比较. 用 MathDesk 或已安装 workflow 的 scripts/result_record.py 绑定新条目. 标题可润色, 数学或证据变动另立版本并复核下游.

## 2026-12-17 MathDesk 材料分流与命题关联

用户要求查清 BVE 万余份材料中为何只有 86 份关联, 将有研究价值的内容按现行规范接入命题. [分流报告及逐文件清单](reports/materials-20261217/README.md) 覆盖原先未关联的 11421 份. [命题](state/claims.json) 新增 8 条既有局部推导及原文定位, 现显示 51 项. [延伸阅读](state/materials.json) 另管按用途选出的文献、工具、复核、计算与历史, 不作证明前提或导出依据. 去重后 86 → 526 份. 未关联不等于无研究价值.

安装版后端核对原件、反查和五项导出, 既有证明和 Lean 范围不变. 未删除旧件、重做数学审查或授予新形式化状态. 历史卡片复用前重查门禁. [维护、检查与恢复](state/AGENTS_SESSION_LOG.md#2026-12-17-mathdesk-材料分流与命题关联).

## 2026-12-17 随研究关联材料

用户要求把上述材料关联规则同步到插件, 今后在研究中自动维护. 本机 math-research-workflow 2.8.0 已启用. 今后保存有复用价值的文献、计算、工具或失败记录时, 在 CLI 交接或新命题绑定时提供 materials. 未解时先关联具体问题, 后续命题用到再追加. 补录用 math_harness.py link, 不为阅读关联重绑证明. [范围及核查](state/AGENTS_SESSION_LOG.md#2026-12-17-随研究关联材料).

## 2026-12-17 数学总览与写作

用户要求 MathDesk 先呈现目标和数学背景, 接入 math-writing. [总览](state/overview.md)分述左定空间的稠密性和弦的相邻谱极值, 区分固定密度的渐近问题和固定指标的优化问题. 以后随研究方向同步这两节, 不把运行记录写进数学正文. 本机 workflow 2.9.0 取代上条版本, 材料关联规则不变. [核查范围](state/AGENTS_SESSION_LOG.md#2026-12-17-数学总览与写作).

## 2026-12-17 第十二谱隙的计算用途

用户要求说明截图中证书的意义. [清单](state/claims.json)将六次区间计算、排除旧表值的[解析证明](results/revisions/Gap12.md)和合并核验的范围分开解释. 本机 workflow 2.9.1 和 MathDesk 先展示用途, 严格核验只含指定的算术, 不覆盖特征值编号. 未改变数学原件或复核结论. [验收](state/AGENTS_SESSION_LOG.md#2026-12-17-第十二谱隙的计算用途).

## 2026-12-17 BVE 研究综述与长期维护

用户要求按现行规范完整适配 BVE, 在 MathDesk 中阅读综述, 不干预运行中的 Step. [综述](docs/living-survey.md)分九节讨论删项、换基、比值和谱隙, [研究索引](state/research.json)组织主线、四个未解问题、专题、记号与引文. [分稿导读](docs/manuscript-guide.md)按题名列出 42 稿的现用位置与初审. 安装版后端核对了原件、附录、历史留稿和变动提示. 这是读者版整理, 未改变既有证明与 Lean 复核范围. [详细检查](state/AGENTS_SESSION_LOG.md#2026-12-17-bve-研究综述与长期维护).

今后由已安装的 math-research-workflow 的 scripts/math_harness.py brief --project . 查待复核节和已有核验缺口. 结果、阻碍或引文有实质变化时, 同步更新相应正文与研究索引, 用 research --project . --input 传入改动和已复核的节名. 只给真实证明依赖登记 depends, 不把对照文献当作前提. 原稿有后继版本时同步导读.

## 2026-12-18 BVE 公开交付与仓库首页

用户要求清点未跟踪材料, 只发布有依据的研究材料, 其余加入忽略规则, 重写 README 后同步 GitHub, 不干预 Step. [分流与发布范围](reports/publication-20261218/README.md)覆盖 13,806 项, 56 个原路径纳入公开清单. 两种换行设置下检查命题、前提、复核和综述, 未改变数学结论或增加 Lean 验收. [会话与续接](state/AGENTS_SESSION_LOG.md#2026-12-18-bve-公开交付与仓库首页).

以后中英文 README 各用一屏介绍问题、代表结果、复核边界及参与方式. 综述正文在 docs/living-survey.md, 记号与引文在 state/research.json. 导出 [GitHub 阅读版](docs/survey-github.md)时把 Desk 内部命题与专题链接换成证明或问题入口, 记号与引文链接指向文末相应条目, 按原索引更新附录, 不分头改写两份正文. 用已安装 workflow 的 research 同步核对过的章节. 原件与旧审核不重绑. 对照本机和远端时区分提交与未发布工作树, 不整库暂存.

## 2026-12-21 BVE 研究地图与反例对照

用户希望工作流在日常研究时维护路线、条件和反例, 先在 BVE 看多问题项目的阅读效果. 本次保留历史绑定图, 从 [现用清单](state/claims.json) 导出五个可切换的问题: [固定指标比值](problems/routes/ratios.md), [高阶谱隙与驻点延拓](problems/routes/gaps.md), [收敛侧闭包](problems/routes/deletions.md), [闭子空间的逼近](problems/routes/constraints.md), [第十二谱隙](problems/routes/gap12.md). 原 51 个可见条目的陈述、直接前提和核验范围不变. 另有 32 个阅读条目, 其中 11 条为拟议路线. 只记录下一步想检验的归约, 不当作已证明的充分性定理.

使用 math-research-workflow 2.28.1 或随包的 MathDesk 0.8.10. 只在有可保留的变化时维护原条目: 未证方案写在 open 的 proposed_route, 条件命题用 route. 写清目标 goal, 同时需要的 conditions, 一项 test 或实例 example. 反例只用 links 中的 refutes 指向被它否定的精确陈述. needs 仍只记直接证明前提. 交接时可用 record 附 map, 补录用 link. 实际命令如 `MathDesk.exe --cli brief --project . --claim Gap12`. 修改后只核对受影响的综述节. 单阱、跳跃首项和旧表下界三项为对照, 暂无针对新指向的严格独审. 旧证据不能为新关系背书. [接续和实测](state/updates-202612.md#2026-12-21-研究地图与反例对照).

## 2026-12-23 历史记录与可移植工作稿

用户要求把原有本地工作也同步到公开主仓和 fork, 旧记录与 Lean 稿先去除私密信息并整理为可移植版本. [旧题录](reports/legacy-20261223/README.md)按原日期整理选择、失败与后继, [旧稿恢复](formal/legacy-portable/README.md)补齐五份 Legendre 源及顶层模块的 Lake 入口. 从空项目输出编译六个入口所需的 53 个模块, 草稿仍有占位. 旧采用清单绑定 lean-proof/lakefile.lean, 该配置与 zip 中的原件同字节保留. 补齐顶层模块的配置另放 formal/legacy-portable/lakefile.lean. 当前四项 Lean 核验和退役状态不变. 后续只从独立目录复现旧稿, 不将原始会话、机器路径、缓存或身份转录加入提交. [范围与核查](state/updates-202612.md#2026-12-23-历史记录与可移植工作稿).

## 2026-12-23 A13–A15 定量逼近

用户要求先独立复核讲义三项与报告三项加强, 通过后按三个问题登记, 同步公开主仓与 fork. 通过三组分开的陈述盲读和完整证明比对后, [六项解析研究稿](results/krein-approximation/README.md)逐项绑定[原件与全文意见](reports/krein-approximation-20261223/README.md). A13 确定三段误差与临界、超临界首项; A14 区分同一组基的好子列和逐列节省; A15 的密度临界值属于收敛侧. 次临界常数、窗口最优性和收敛侧速度未由这些证明给出. 现行地图为 problems/map.md, 接续为 state/README.md. 用安装版 `mathdesk result . --evidence A15-Threshold` 核对版本与范围. 六项均非 Lean 核验, 不继承旧编号的批准. [判断依据与操作](state/updates-202612.md#krein-20261223).
