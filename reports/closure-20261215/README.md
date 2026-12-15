# 42 份原稿现在该读哪一版?

[问题地图](../../problems/README.md) · [首次复审](../reaudit-20261215/README.md) · [逐项对应表](coverage.tsv) · [Lean 证明范围](../../formal/README.md)

35 份专题稿中, 16 份在首次审阅的假设和范围内可用. 另外 19 份专题稿和 7 份综述均有后继文本. **使用下表的替换段落, 不要整篇引用被退回的原稿.** 这里的复核针对指定推导; 依赖的文献、旧数表和机器证明须另看各自的证据.

## 三处会改变结论的修正

1. **单阱.** [光滑对称反例](../../results/B2/single-well.md) 给出第三与第二特征值之比大于 9/4. 这推翻全指标断言, 不涉及首对. [下确界](../../results/B2/README.md) 仍为 1 且取不到. [跳跃密度](../../results/B2/steps.md) 说明为何不能普遍写出旧的收敛首项.
2. **第十二谱隙.** [密度、包围与编号](../../results/revisions/Gap12.md) 给出 $R=4$ 下的严格可行上界 $D_{12}<0.255933600$, 排除旧表的 0.25593826 为最小值. [独立复算](records/Gap12/report.json) 覆盖解析桥; [Lean](../../research/artifacts/Corrections-20261215/lean/Gap.lean) 只核验其中的整数运算. 全局最优值未知.
3. **增长对象与变分.** [左定空间](../../results/revisions/Left.md) 区分乘积与对数和, 并更正低阶展开. [多开关](../../results/revisions/Multi.md) 在固定能量空间上对质量型微分. 首隙的全局结论不自动推广到更高指标; [盒约束条件](../../results/revisions/First.md) 不等同于无约束驻点.

## 26 项替换

点击左列查首轮退回理由, 中列读修订稿, 右列查独立复核及限制. 同稿内有多节时按编号定位; 精确行号在 TSV 中.

| 原稿编号 | 现用段落 | 复核项 |
| --- | --- | --- |
| [Abase-1](../reaudit-20261215/Abase.md) | [第二左定空间的完备性与两种逼近](../../results/revisions/Left.md) | [FixLeft2-1](records/FixLeft2/report.json) |
| [Abase-2](../reaudit-20261215/Abase.md) | [第三左定空间的型矩与完整原族窗口](../../results/revisions/Left.md) | [FixLeft2-2](records/FixLeft2/report.json) |
| [Abase-3](../reaudit-20261215/Abase.md) | [正交逆像, 代数闭式与真实的多项式系](../../results/revisions/Left.md) | [FixLeft2-3](records/FixLeft2/report.json) |
| [Abase-5](../reaudit-20261215/Abase.md) | [跳变准则的逐项条件与对角临界](../../results/revisions/Left.md) | [FixLeft2-4](records/FixLeft2/report.json) |
| [Amoment-2](../reaudit-20261215/Amoment.md) | [A5 的扰动界控制乘积而非对数](../../results/revisions/Left.md) | [FixLeft2-5](records/FixLeft2/report.json) |
| [Bratio-1](../reaudit-20261215/Bratio.md) | [重复配置的倍指标与单位胞元的首对](../../results/revisions/Ratios.md) | [FixRatios-1](records/FixRatios/report.json) |
| [B2raw-1](../reaudit-20261215/B2raw.md) | [下确界与不取到; 另见跳跃密度与单阱反例](../../results/B2/README.md) | [Repaired-2](../reaudit-20261215/Repaired.md) |
| [Bn1-1](../reaudit-20261215/Bn1.md) | [可测盒类首隙的极大元与极小元](../../results/revisions/First.md) | [FixFirst2-1](records/FixFirst2/report.json) |
| [Bn1-2](../reaudit-20261215/Bn1.md) | [任意极小元都给出同一阱族好根](../../results/revisions/First.md) | [FixFirst2-2](records/FixFirst2/report.json) |
| [Bn1-4](../reaudit-20261215/Bn1.md) | [一般指标的可行变分与数表校正](../../results/revisions/First.md) | [FixFirst2-3](records/FixFirst2/report.json) |
| [Bphase-1](../reaudit-20261215/Bphase.md) | [垒族界面传输和闭盒估计](../../results/revisions/First.md) | [FixFirst2-4](records/FixFirst2/report.json) |
| [Brigid-1](../reaudit-20261215/Brigid.md) | [小反差对称线的唯一极小点](../../results/revisions/Rigid.md) | [FixRigid-1](records/FixRigid/report.json) |
| [Brigid-2](../reaudit-20261215/Brigid.md) | [全反差对称线与角点极限](../../results/revisions/Rigid.md) | [FixRigid-2](records/FixRigid/report.json) |
| [Brigid-3](../reaudit-20261215/Brigid.md) | [任意反差下好根必对称](../../results/revisions/Rigid.md) | [FixRigid-3](records/FixRigid/report.json) |
| [Brigid-4](../reaudit-20261215/Brigid.md) | [小反差刚性及单调性阈值](../../results/revisions/Rigid.md) | [FixRigid-4](records/FixRigid/report.json) |
| [Bmany-2](../reaudit-20261215/Bmany.md) | [正谱完备性与固定编号的弱星连续性](../../results/revisions/Multi.md) | [FixMulti-1](records/FixMulti/report.json) |
| [Bmany-3](../reaudit-20261215/Bmany.md) | [最小化 relay 的事件导数, Schur 分裂与紧反射带](../../results/revisions/Multi.md) | [FixMulti-2](records/FixMulti/report.json) |
| [Blocal-1](../reaudit-20261215/Blocal.md) | [移动界面的质量型微分与点值谱和](../../results/revisions/Multi.md) | [FixMulti-3](records/FixMulti/report.json) |
| [Blocal-2](../reaudit-20261215/Blocal.md) | [残差的局部可逆性与边界退化](../../results/revisions/Multi.md) | [FixMulti-4](records/FixMulti/report.json) |
| [OverviewA-1](../reaudit-20261215/OverviewA.md) | [第二阶综述中的谱矩, 增长与稳定性](../../results/revisions/Left.md) | [FixLeft2-6](records/FixLeft2/report.json) |
| [OverviewA-2](../reaudit-20261215/OverviewA.md) | [第三阶综述的尺度, 最小支与带源递推](../../results/revisions/Left.md) | [FixLeft2-7](records/FixLeft2/report.json) |
| [OverviewN-1](../reaudit-20261215/OverviewN.md) | [首隙综述的证明与失败路线](../../results/revisions/First.md) | [FixFirst2-5](records/FixFirst2/report.json) |
| [OverviewN-2](../reaudit-20261215/OverviewN.md) | [小反差对称线的导数与符号](../../results/revisions/Rigid.md) | [FixRigid-5](records/FixRigid/report.json) |
| [OverviewN-3](../reaudit-20261215/OverviewN.md) | [全反差刚性的相位比较与推论](../../results/revisions/Rigid.md) | [FixRigid-6](records/FixRigid/report.json) |
| [OverviewB-1](../reaudit-20261215/OverviewB.md) | [分段连续密度的极值, 形状约束与固定指标候选](../../results/revisions/Ratios.md) | [FixRatios-2](records/FixRatios/report.json) |
| [OverviewB-2](../reaudit-20261215/OverviewB.md) | [谱问题综述的边界项, 外引条件与极值范围](../../results/revisions/Ratios.md) | [FixRatios-3](records/FixRatios/report.json) |

## 版本与限制

- B2 的下确界、跳跃密度与单阱分别见 [Repaired-2/3](../reaudit-20261215/Repaired.md) 和 [Well-1](../reaudit-20261215/Well.md). [另三条局部更正](../../results/ERRATA.md) 对应 Repaired-1. 后继证明不增加原稿分母.
- [左定初审](records/FixLeft/report.json) 指出逐阶张成相同不等于逐项相同; [首隙初审](records/FixFirst/report.json) 指出一阶条件与局部充分性应当分开. 两次退回后分别换人复审. 最终包内 Left2.md 与 First2.md 对应本仓库 Left.md 与 First.md, 发布前逐字节配对.
- records 存独立审阅报告、冻结清单、派发索引和接收凭据. 原生转录、原文摘录、首次退回的输入和完整冻结目录留在本机恢复包. 这些记录不代表工具库发布或 Blueprint 接收.
