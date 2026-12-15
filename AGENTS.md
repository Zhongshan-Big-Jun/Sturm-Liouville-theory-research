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

维护 Sturm-Liouville 边值问题的两条长期研究线: 左定空间/正交系及特征值比值/谱隙极值. 区分既有文献, 合作者工作和项目推导. 当前问题编号, 范围, 依赖和未闭合项统一读 [问题地图](problems/README.md); 选证明读 [逐项替换](reports/closure-20261215/README.md), 接手读 [RESUME](state/RESUME.md). 本文件不另维护逐轮数学状态.

## 每次进入与交付

1. 先读根及适用子目录 AGENTS.md/AGENTS.override.md, [物理布局](blueprint-project.json), [仓库说明](docs/repository-guide.md) 和 [归档规则](docs/archive-policy.md). 检查实际分支, HEAD 与工作树, 保留既有未提交/未跟踪内容.
2. 根据本次用户请求界定动作. 分析请求不授权编辑; 已完成阶段的派发/发布要求按当时范围读取. 本次明确指令优先于冲突的历史授权, 不自动重启旧任务或扩大提交范围.
3. 引用数学结果时读取实际陈述及依赖; 目录/状态标签/最新日期不能替代证明. 本地修改完成后按请求做相称验证, 如实报告失败和未执行项.
4. 每组连贯改动后在本文件留简短有日期的请求/决定/结果摘要, 详细具体对话与操作追加到 [state/AGENTS_SESSION_LOG.md](state/AGENTS_SESSION_LOG.md). 保持原历史前缀字节, 不为记录更新再递归记日志.
5. [RESUME](state/RESUME.md) 顶部只呈现当前接续, [current.json](state/current.json) 维持兼容摘要; ID, run, 预算与接收状态必须有实际来源. 无派发的维护任务不伪造 Q-/R- 身份.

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

- 当前问题和优先级见 [27 个编号](problems/README.md), 使用原稿前先读 [替换表](reports/closure-20261215/README.md), 首次退回原因见 [逐稿复审](reports/reaudit-20261215/README.md). 原 research_map.md 与 docs/research-guide.md 绑定旧审查, 维持字节和路径. 原图的 SOLVED/STRICT 不自动迁移.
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
