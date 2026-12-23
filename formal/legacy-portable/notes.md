# 旧声明的对象和范围

[恢复源码](README.md) · [逐日记录](../../reports/legacy-20261223/README.md) · [数学推导](../../docs/method-notes.md) · [当前核验范围](../README.md)

2026 年 10 月的四份进度表反复记录了以下工作. 这里按数学对象合在一起. 文件名相对解包后的 `lean-proof/` 目录. 只有[归档索引](../legacy.tsv)或[补充清单](README.md)内的文件才是本包的入口; 有些实验在独立的候选工程中进行, 此处保留其问题与适用范围.

## 10 月 12 日: 加权弦

光滑参考路线先在给定上下界内逼近可测密度, 同时控制相位误差. 区间长度为正, 密度有严格正的下界. 这一段的绝对连续性、正半径向量和光学相位极限, 与把相位编号接到变分本征值的步骤分开. 从后一个步骤才能转向同一编号的本征值渐近.

合并阶梯的路线允许极限切点重合或落在端点. 在切点变化造成的带状区域上积分, 使用高度界控制 $L^1$ 误差. 空段和相邻同值段可给出相同的几乎处处密度. 这不保证某个压缩表示已形式化, 也不证明跳点系统的非退化性.

| 阅读顺序 | 恢复后的位置 |
| --- | --- |
| 箱内逼近与有限网格 | `SL/Weighted/WeylAuthorV257/SmoothDensityApproximation.lean`, `SmoothFiniteGrid.lean` |
| 参考相位 | 同目录的 `SmoothReferenceAC.lean`, `SmoothReferenceAngle.lean`, `SmoothReferenceDerivative.lean` |
| 误差与极限 | 同目录的 `SmoothReferenceError.lean`, `SmoothReferenceLimit.lean`, `SmoothStripIntegral.lean` |
| 光滑参考的组合入口 | `SmoothStepList.lean`, `WeylStage21.lean` |
| 阶梯密度的带状估计与合取 | `G2CoalescingStepL1.lean`, `G2CoalescingSourceContractV460.lean` |

## 10 月 16 日: Bessel 与 Sobolev 的坐标

`GrubbSameCoordinateVerified.lean` 中的 `SL.Analysis.OriginalGrubbFoundations.source_actual_same_coordinate_six_contracts` 是一个含六部分的合取. 全空间部分使用同一分布坐标, 涉及 Fourier 尺度、$1<p<\infty$ 和双向范数界. 局部部分讨论开集上的限制、商范数、保持支集的逼近与近最优延拓. 从全线限制回区间时要另查限制核. 一个组合入口不是六次独立验收.

## 10 月 19 日: 自然幂、闭图与逆

以下三组是当时独立候选的范围, 不在上述源码归档的构建目标中. 取原区间 $(-1,1)$ 上未缩放 Lebesgue 测度的复 $L^p$, $1\le p\le\infty$, 并取

$$
 T_Cu=-u''+Cu,\qquad
 u'(1)=u'(-1)=\frac{u(1)-u(-1)}2 .
$$

1. **迭代图与弱链.** 对 $C\in\mathbb R$ 和自然数 $N$, 从图迭代出发, 逐步恢复到 $2N$ 阶的弱导数链. 对每个 $0\le j<N$, 在第 $2j$ 阶连续代表上施加原边界条件. 范数比较中的常数先于向量和同一零阶类的代表链选取. 历史声明名为 `actual_all_p_full_natural_power_two_term_graph_norm_root`.
2. **闭图.** 图子空间从乘积继承最大范数. 两项范数和介于最大范数与其两倍之间. 该比较本身不证明闭性; 还要把极限送回原幂图. $N=0$ 的图恰是对角线.
3. **正移位逆.** 当 $C>0$ 时, 先由 Green 解构造逆 $B$, 再把图写为 $\{(B^Nv,v):v\in L^p\}$, 因而幂域为 $\operatorname{range} B^N$. 历史声明为 `actual_original_positive_inverse_power_root`. 这一步用到了 $C>0$; 前两步允许 $C=0$ 和负移位.

[同期研究笔记](../../docs/method-notes.md)解释了弱导数、图空间与端点条件的连接. 这些候选的旧回执针对各自的源码与定义. 这里不将其转为现行 Lean 结果, 也不从自然幂推出复幂域或 $p=\infty$ 的稠密性.
