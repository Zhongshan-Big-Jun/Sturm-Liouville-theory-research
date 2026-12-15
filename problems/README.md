# 问题地图 · 哪些证明值得接着用?

[首页](../README.md) | [逐稿审阅与限制](../reports/reaudit-20261215/README.md) | [形式化入口](../formal/README.md) | [旧图与依赖](../research_map.md) | [接续](../state/RESUME.md)

2026-12-15. 保留原来 27 个问题编号. 本页优先给出下一步该读的材料. “通过”仅指指定稿件在给定前提下的独立解析复审. “旧证据”表示本轮未直接重核相应材料. 旧图中的 SOLVED、STRICT 和历史 PDF 不代表本轮结论. 请按 [26 项替换表](../reports/closure-20261215/README.md) 选现用段落. [Lean 四项](../formal/README.md) 分别给出精确声明和依赖.

## A · 原族、约束和替代系

固定 $c>0$, 真正的复空间 $\mathcal H_c^s=D(K_c^{s/2})$. 先查每一项是否在域内, 再谈其闭包. 不能把形式微分表达式直接当成真算子幂.

| 编号 | 可以从哪里开始 | 边界与下一步 |
| --- | --- | --- |
| A1 | [原族成员窗口](../docs/SL_fractional_left_definite.tex) | [Awindow-1 通过](../reports/reaudit-20261215/Awindow.md). 稠密窗口 $0\le s<7/2$; 临界处非仿射原成员出域. |
| A2 | [同一全窗口证明](../reports/reaudit-20261215/Awindow.md) | 覆盖 $3/2\le s<2$. 系数与投影误差见 [低阶修订](../results/revisions/Left.md). |
| A3 | [一般受约束判据](../tools/constrained-denseness-runs.md) | 一般非坐标约束开放. 先区别逐项筛选、投影和重组. |
| A3-KREIN-FINITE | [逐项筛选 §7](../docs/SL_full_window_deletions_and_finite_constraints.md) | Awindow-3 通过. 固定模型、成员窗口内的有限连续约束, 只给连续中心迹的坐标核交分类. |
| A4 | [矩可表性与成员条件](../reports/reaudit-20261215/Amoment.md) | 对角模型中的修补不闭合任意 Hilbert 空间情形. |
| A5 | [增长对象](../results/revisions/Left.md) · [递推核验](../research/artifacts/Corrections-20261215/lean/Repairs.lean) | 乘积超多项式, 不是对数和超多项式. 真实解与乘积模型分开. |
| A6 | [递推与 K1](../reports/reaudit-20261215/Amoment.md) | 指定族的两个专题稿通过. 不推广到任意系数与非齐次项; [旧综述有误](../reports/reaudit-20261215/OverviewA.md). |
| A7 | [代数逆与域](../tools/krein-power-domain-polynomial-obstruction.md) | 旧证据. 形式逆不保证原成员属于高阶域; 对照 A1. |
| A8 | [三阶余有限](../reports/reaudit-20261215/Abase.md) | Abase-4 通过. 尺度、逆像和轨迹见 [修订](../results/revisions/Left.md). |
| A9 | [临界迹字典](../tools/krein-fractional-trace-dictionary.md) | 旧证据. 逐阶核对边界层, 不由整数阶类推临界阶. |
| A10 | [整数阶 Riesz 替代基](../docs/SL_integer_left_definite_riesz_systems.md) | Awindow-5 通过. 不是原族基性或无条件逼近速率; 非整数阶另做. |
| A11 | [任意保留集](../docs/SL_full_window_deletions_and_finite_constraints.md) | Awindow-3 通过. 两奇偶倒数和均发散时有缺迹闭包; 任一收敛时无限余维, 闭包全描述未完. |
| A12 | [余有限分类](../docs/SL_cofinite_all_orders.tex) | Awindow-2 通过. 三个临界点 $1/2,3/2,5/2$ 均归入要求较少迹的一侧. |

**依赖.** A1 的成员窗口限定 A12 和 A11. 两者给出 A3-KREIN-FINITE 的逐项筛选条件. A10 另换基, 不能当作任意删项的补证.

## B · 比值与谱隙

两端 Dirichlet, $-u''=\lambda\rho u$. 先分清问题是固定密度、固定指标, 还是两者同时优化. 形状限制、可测盒类和固定块数不是同一个可行域.

| 编号 | 可以从哪里开始 | 边界与下一步 |
| --- | --- | --- |
| B1 | [上确界与胞元](../reports/reaudit-20261215/Bratio.md) | 改用 [胞元拼接与编号证明](../results/revisions/Ratios.md). 不使用单阱全指标界. |
| B2 | [下确界后继稿](../results/B2/README.md) | 下确界 1 且取不到, 固定密度比值趋于 1. [相角计数](../results/B2/steps.md) 另读. [单阱反例](../results/B2/single-well.md) 有单独的 [Lean 根](../research/artifacts/Well-20261215/lean/Well.lean). |
| B3 | [固定指标候选](../docs/SL_fixed_n_supremum.tex) | Bratio-3 通过限于候选系统. 固定指标全局最优性 O1/O2 未决. |
| B3-CANDIDATE-LIMIT | [候选极限](../reports/reaudit-20261215/Bratio.md) | 给定平衡候选的比值递减及极限; 不能替换为上确界序列. |
| B4 | [首隙极值](../results/revisions/First.md) · [刚性](../results/revisions/Rigid.md) | 可测盒类首隙极值子在 a.e. 意义下唯一. 多开关看 [Bmany-1](../reports/reaudit-20261215/Bmany.md) 与 [G2](../reports/reaudit-20261215/Blocal.md), 两项通过不推出 ND/G1 或全局唯一性. |
| B4-SUP-LIMIT | [局部框架及极限](../reports/reaudit-20261215/Blocal.md) | 固定 $n$ 的大反差极限和有限 $R$ 极值位置不同. 用 [修订版的假设与证明](../results/revisions/Multi.md). |
| B4-INF-LIMIT | [对称三块首隙](../docs/SL_gap_n1_inf_limit_proof.tex) | Bn1-3 通过, 限定对称类和原缩放. |
| B5 | [测度方向](../reports/reaudit-20261215/OverviewB.md) | 开放. 综述的形式类比不能确立测度极值理论. |
| B6 | [非线性推广](../reports/reaudit-20261215/OverviewB.md) | 开放. 线性谱论证不直接迁移. |
| B7 | [固定值移动界面](../tools/finite-interface-second-derivative.md) | 旧证据. [Blocal-1 修订](../results/revisions/Multi.md) 证明所用条件并提醒: 跳点变分须回到质量型, 不能直接乘不连续系数与点质量. |
| B8 | [相位枚举](../scripts/README.md) | 数值诊断. 有限采样不认证整域根数或符号. |
| B9 | [残差与反射](../reports/reaudit-20261215/Blocal.md) | 数值诊断. 有限差分端点和几何纯度另查. |
| B10 | [半谱与扇区的历史证据](../research_map.md) | 仅原局部范围. 核对极点和原/共轭坐标, 不能外推到 G1. |
| B11 | [有界实方向的谱尾](../docs/SL_bounded_direction_spectral_tail.md) | Bratio-4 通过. 不覆盖移动跳点的分布方向; 截断与求积误差须分开. |

**依赖.** B1 的联合上确界和 B2 的联合下确界不解决 B3. B4 的精确开关计数先限制候选结构, G2 再排除有界反差下的块宽退化. 从局部对称性走到全局仍缺非退化与延拓论证. [第十二谱隙反例](../results/revisions/Gap12.md) 已排除旧表的最优性; 其余数表分别判断.

旧版 [证明导航](../docs/research-guide.md) 和 [研究图](../research_map.md) 与历史审查绑定, 仍按原版本读取. 工具卡的当前复用许可另查 [工具库](../tools/README.md).
