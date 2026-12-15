# 四个定理的 Lean 核验

[首页](../README.md) · [解析修订](../reports/closure-20261215/README.md) · [旧源码检索](legacy.tsv)

在仓库**根目录**执行. [工具链](../lean-toolchain) 为 Lean 4.31.0; [依赖锁](../lake-manifest.json) 固定 mathlib 和传递依赖. 首次构建可先用 `lake exe cache get` 获取 mathlib 缓存.

~~~sh
lake build
lake env lean formal/Audit.lean
~~~

第一条编译四个目标. 第二条在[同一环境](Audit.lean)打印四个定理实际依赖的公理. 本次在本机复用锁定版本的包缓存, 通过 Lake 的 `--packages` 指向相同提交; 未做空缓存下载测试.

## 可引用的范围

| 定理与代码 | 证明了什么 | 额外输入 | 收据 |
| --- | --- | --- | --- |
| [BVE.b2](../research/artifacts/B2-20261215/lean/Main.lean) | 固定密度相邻比值趋于 1; 联合下确界 1 且不取到 | [regular_growth](../research/artifacts/B2-20261215/citation.json): 正单谱穷尽枚举与二次增长 | [B2](../research/artifacts/B2-20261215/proved/LEAN.json) |
| [BVE.Well.counterexample](../research/artifacts/Well-20261215/lean/Well.lean) | 所有充分小的正扰动给出光滑对称严格单阱, 且每个升序谱枚举都有 $\lambda_3/\lambda_2>9/4$ | [regular_first_variation](../research/artifacts/Well-20261215/citation.json): 常权处对任意连续方向的正则谱与一阶变分 | [Well](../research/artifacts/Well-20261215/proved/LEAN.json) |
| [BVE.repairs](../research/artifacts/Corrections-20261215/lean/Repairs.lean) | A5 递推及乘积增长, B1 给定两条缩放等式后的比值, B4 小反差三角界 | 无项目公理. [明确的假设](../research/artifacts/Corrections-20261215/stage/brief.json) 中两条谱缩放等式未由此定理证明 | [Replacements](../research/artifacts/Corrections-20261215/proved/LEAN.json) |
| [BVE.Gap.certificate](../research/artifacts/Corrections-20261215/lean/Gap.lean) | 6 组整数外包运算的表值与严格有理比较 | 无公理. [实数外包、射击与编号](../results/revisions/Gap12.md) 仍为解析证明 | [D12table](../research/artifacts/Corrections-20261215/proved/LEAN.json) |

前两项的 `exact_root_passed=false`, 标记为 LEAN_WITH_EXTERNAL_AXIOMS. 后两项为 LEAN_STRICT, `exact_root_passed=true`. 前三项还用到 Lean 的 propext, Classical.choice 和 Quot.sound. 两个引用输入都不含比值结论. 旧工程的定理、解析修订全文和待解问题未获这一批的机器验收.

## 怎样核对引文与独立审查

- B2: [定理合同](../research/artifacts/B2-20261215/theorem.json) · [解概念、谱枚举和 Weyl 主项](../research/artifacts/B2-20261215/stage/sources/confirmation.md) · [查库](../research/artifacts/B2-20261215/stage/sources/search.txt).
- 单阱: [定理合同](../research/artifacts/Well-20261215/root.json) · [共同的双侧邻域与变分公式](../research/artifacts/Well-20261215/stage/sources/confirmation.md) · [查库](../research/artifacts/Well-20261215/stage/sources/search.txt).
- 另两项: [三项合取](../research/artifacts/Corrections-20261215/repairs.json) · [整数表](../research/artifacts/Corrections-20261215/table.json).

| 原始计划 | 两位不同审阅者 | 保留的比对退回 |
| --- | --- | --- |
| [B2](../research/artifacts/B2-20261215/plan.json) | [盲读](../research/artifacts/B2-20261215/research/library/reviews/runs/e13933c2c4c6355ae5701b262f042ff34d282decbc1e1f910a1463b596502839-01a278a4-38a6-71c1-b55f-238710b4eaa0/report.json) · [最终比对](../research/artifacts/B2-20261215/research/library/reviews/runs/90908f9734a1325467bbfe632bfd3851771a9627e3ffdae312b17c4a30f97ba2-01a278b1-832d-7e23-97a5-f0cba1be15dc/report.json) | [退回 089dac](../research/artifacts/B2-20261215/research/library/reviews/runs/089dac3eebb1a1c870c5cac26727ae124418deeabc4af7b556fc8cd7b83b4982-01a278a6-281f-7e73-873b-b5838afc967a/report.json) · [退回 85998f](../research/artifacts/B2-20261215/research/library/reviews/runs/85998fc26ba1368ee4bbaf87f081e426f645fe73a323e7d498a0e5ce26810634-01a278ac-e837-77c2-b890-ba5067cd5c38/report.json) |
| [Well](../research/artifacts/Well-20261215/plan.json) | [盲读](../research/artifacts/Well-20261215/research/library/reviews/runs/e107b48671a7f58241277a76adc879c2f3d5e003690e4c0b9ece5e2319b071c4-01a278c7-a4b5-73b0-b5bb-e9bdbdcdad68/report.json) · [最终比对](../research/artifacts/Well-20261215/research/library/reviews/runs/ee8b3a783152d684a4049c22d95d0d54a89c5eb32b1f7a166c3f6175366f57e6-01a278d1-a8db-7300-9ecc-f6130186ad8a/report.json) | [退回 c0e2e4](../research/artifacts/Well-20261215/research/library/reviews/runs/c0e2e4d7d23fec2cad97951de302695d27c0907d0a25b624a1772634bfe04299-01a278ca-3fe8-7fa3-9226-3152b3758ede/report.json) |
| [Corrections](../research/artifacts/Corrections-20261215/plan.json) | [盲读](../research/artifacts/Corrections-20261215/research/library/reviews/runs/6558c0fb803ef252aafab1450a727155d5eb81418ebc7941ecebb953cdd9f694-01a278c6-9e56-7240-99fd-4113dccdd69a/report.json) · [最终比对](../research/artifacts/Corrections-20261215/research/library/reviews/runs/037cae92122a3033039f4a1c96aad2c4e5ecbcec42d33e44253824fb47e41aad-01a278c9-ce02-7072-9002-634ed2dac710/report.json) | 无 |

公开版本提供构建所需源码、预期类型、核验结论与独审报告. 本机完整包另含原文摘录 `sources/originals.txt`、运行快照、冻结输入与原生转录, 这些不随公开版分发. 因此 GitHub 可重编四个定理和查看依赖, 不能离线重放旧审查会话. 各 plan.json 的 runs 路径对应核验时的本机输出, 不是构建依赖.

如要重新生成机器记录, 在与锁匹配的环境下, 用 lean-verify 2.3.0 的 `verify_lean_project.py --project <包>/lean --direct --contract <包>/<合同>.json --lean <lean> --lake <lake> --output <新目录>`. B2 和 Well 还须分别核对 citation.json. 已变动的声明、来源或输入不能继承旧审查.

## 旧工程怎样复用

[历史源码包](legacy-sources.zip) 是旧工作树中 318 份 Lean 源码和三份构建配置的逐字节归档. 解压到独立空目录, 不覆盖当前 checkout. 旧 `lean-proof/` 下被证据绑定的文件留在原路径; 仓库根构建不导入旧 SL 模块. [缓存清理清单](cache-retirement.json) 只涉及无绑定的生成物. 备份在本机恢复目录.

- [文件与导入](legacy.tsv): 65 份当时已跟踪、253 份未跟踪. 文件名与行号按归档内路径解释. 旧编译状态与占位符计数不作现行判定.
- [符号定位](symbols.tsv): 例如 `rg '^actual_measurable_indexed_eigenvalue_normalized_tendsto' formal/symbols.tsv`. 从 `SL/Weighted` 下的 Model、Volterra、MeasurableDDWeyl 和 MeasurableWeylComplete 检查实解与复解、a.e. 代表及谱枚举的双向对应. 左定空间先读 `SL/Krein` 中的 SpectralFoundation 与 SpectralPowers.
- [其他历史路径](historical-paths.tsv): 这是本机旧快照、试验与审核包的定位索引, 不在源码压缩包覆盖范围. 不按路径计数推断独立证明数.
