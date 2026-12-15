# Sturm–Liouville 边值问题研究

[English](README_EN.md) · [27 个问题](problems/README.md) · [42 份稿件的现用版本](reports/closure-20261215/README.md) · [Lean](formal/README.md) · [当前接续](state/RESUME.md)

这个项目研究两个问题: 在真实算子幂域里, 删掉哪些多项式仍能逼近任意函数? 在密度受限的弦上, 相邻特征值的比值和间距能有多大、能有多小?

## 从一个可核对的结论开始

对两端固定、密度有正上下界的弦, 每个相邻特征值比值都大于 1, 但可以任意接近 1. **全体密度和指标上的下确界是 1, 而且取不到.** 常密度就能给出逼近序列; 要对每个固定密度证明收敛, 才用到谱渐近.

[读 B2 证明](results/B2/README.md) · [分段密度与收敛速度](results/B2/steps.md) · [核对 Lean 依赖](formal/README.md)

**复审更正.** 单阱形状并不保证所有相邻比值都以常密度为上界. 对一个光滑的对称单阱扰动, 第三与第二特征值之比超过 $9/4$. [读反例](results/B2/single-well.md). 此结果不涉及首对比值.

## 一张数表的反例

密度介于 1 和 4 时, 第十二谱隙能小到什么程度? [一根给定的分层弦](results/revisions/Gap12.md) 满足
$$
\lambda_{13}-\lambda_{12}<0.255933600<0.25593826.
$$
右端是旧表的数值, 因此它不是最小值. [整数区间计算](research/artifacts/Corrections-20261215/lean/Gap.lean) 已由 Lean 内核核验; 两根的存在与编号见解析证明. 真正的最小值仍待确定.

## 选择研究线

| 想查什么 | 推荐起点 | 使用时注意 |
| --- | --- | --- |
| 原多项式族能在哪些阶数使用? | [成员窗口](docs/SL_fractional_left_definite.tex) · [独审](reports/reaudit-20261215/Awindow.md) | 固定 $c>0$, $0\le s<7/2$. 进入幂域先于讨论稠密性. |
| 删项、有限约束与替代基 | [全窗口删项](docs/SL_full_window_deletions_and_finite_constraints.md) · [整数阶替代系](docs/SL_integer_left_definite_riesz_systems.md) | 逐项筛选不同于投影或更换基. |
| 固定序号的比值上确界 | [平衡候选](docs/SL_fixed_n_supremum.tex) · [独审](reports/reaudit-20261215/Bratio.md) | 候选序列的极限不证明全局最优性. |
| 谱隙极值与对称性 | [首隙极值](results/revisions/First.md) · [多开关与质量型](results/revisions/Multi.md) | 精确零点的块宽控制不解决高阶 ND/G1. |
| 能否复用旧证明? | [逐项替换表](reports/closure-20261215/README.md) · [首次审阅](reports/reaudit-20261215/README.md) | 16 份原稿按复审范围使用, 26 份按新稿替换相应段落. |

## 核对证明

在仓库根目录运行 `lake build`, 再运行 `lake env lean formal/Audit.lean` 检查四个定理的公理依赖. [核验清单](formal/README.md) 区分不含项目公理的两项证明和各用一条外部谱论输入的两项证明.

## 仓库怎么用

- **接手或找资料**: [问题地图](problems/README.md) 给出编号和依赖; [工具库](tools/README.md) 记录复用限制; [脚本导航](scripts/README.md) 区分数值与证书.
- **核对版本**: [仓库说明](docs/repository-guide.md) 解释源稿、PDF 和旧审查. [历史研究图](research_map.md) 与 [旧证明导航](docs/research-guide.md) 保留供追溯.
- **继续工作**: [协作约定](AGENTS.md) · [研究直觉与人的批注](docs/PROJECT_UNDERSTANDING.md) · [接续记录](state/RESUME.md).

本仓库汇集既有文献、合作者材料与人机合作推导, 归属以实际来源为准. 研究与核验使用 [数学研究插件](https://github.com/xsoc1/rigorous-open-math-research).
