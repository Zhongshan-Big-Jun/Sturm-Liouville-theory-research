# Sturm–Liouville 边值问题研究

[English](README_EN.md) · [研究地图](problems/map.md) · [研究综述](docs/survey-github.md) · [手稿与修订](docs/manuscript-guide.md) · [Lean 复核范围](formal/README.md)

我们研究两个问题: 在左定空间中删去哪些多项式仍能保持稠密性? 对两端固定、密度有正上下界的弦, 怎样分配密度才能使相邻特征值的比值或间距达到极值?

## 从三个问题开始

- **多项式逼近.** 对本项目研究的耦合边界算子 $K_c$ ($c>0$), 原多项式族全体属于 $D(K_c^{s/2})$ 且线性包稠密, 当且仅当 $0\le s<7/2$; 达到临界阶后, 部分多项式已不属于该空间. [定义与证明](docs/SL_fractional_left_definite.tex) · [解析复审](reports/reaudit-20261215/Awindow.md)
- **有限维误差.** 固定 $0<\alpha<1$. 要求目标与次数至多 $M+1$ 的相容多项式都在 $[-1,0]$ 上含两端的 $\lfloor\alpha M\rfloor$ 个等距点取零. 在第二层量误差时, 更高阶单位球的最坏误差趋于零当且仅当 $\alpha\le1/\pi$. [A13–A15: 删项、换基与采样](results/krein-approximation/README.md) · [解析复核](reports/krein-approximation-20261223/README.md)
- **弦的谱比值.** 光滑对称单阱密度也能使 $\lambda_3/\lambda_2>9/4$. 这否定了把常密度上界推广到所有相邻指标的说法, 不涉及首对特征值. [反例与证明](results/B2/single-well.md) · [Lean 复核所用的一阶变分定理](research/artifacts/Well-20261215/citation.json)

## 复核与参与

在仓库根目录运行 `lake build`, 再运行 `lake env lean formal/Audit.lean` 查看四个定理的公理依赖. [核验清单](formal/README.md)说明其中两项使用的外部谱论结果, 以及哪些步骤仍须阅读解析证明.

提问请在 Issue 中注明命题和原文位置. 修改证明请从独立分支提交草稿 PR, 写清假设、改动和复核范围. [协作约定](AGENTS.md) · [资料与版本](docs/repository-guide.md) · [当前接续](state/README.md) · [旧稿复现](formal/legacy-portable/README.md)
