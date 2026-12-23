# lean-proof 形式化状态总表

> **状态按原稿日期解读.** 单个合取根、独立候选与全工程的覆盖范围不同. 历史状态不替代当前四项核验. [恢复旧工程](../formal/legacy-portable/README.md) · [10 月 12–19 日的声明与范围](../formal/legacy-portable/notes.md) · [现行核验](../formal/README.md)

<!-- lean-joint-current:start -->
## 2026-10-09 当前通过的有限形式化增量

| 问题连接 | 实际根 | 已严格机器核验及独立语义审查的范围 | 后续连接 |
| --- | --- | --- | --- |
| A1/A10/A11/A12 分析基础 | `SLVerified.krein_domain_root` | 真复 L2, 商类不变迹/作用与复线性; 任意 L2 Second 构造/参数化; 内部真导数、a.e. 真二阶导数与坐标弱恒等式 | 逆向经典弱 H2, 全复域能量/自伴正性/闭性, 真逆及幂域 |
| 原边界多项式族 | `SLVerified.krein_polynomial_root` | 任意零 residues 实多项式域成员及实际作用; p0/p1 和所有 m>=2 的两族; 第一变量线性 Green 能量 | 密度/完整族、整数阶替代系及真实幂域 |
| B11/谱比/谱隙加权基础 | `SLVerified.weighted_dd_root` | 任意正有界可测密度、连续复值的真范数桥; 所有 L,rho>0,n>=1 的常 DD 解、质量1及商范数1 | 一般密度谱存在、全谱/排序/完备性, DN 显式族及极值链 |

三个非空独立预写合同均 exact=true, 标准允许公理为 propext/Classical.choice/Quot.sound, 无新增研究公理. 完整实际类型盲读与另人语义审查分别通过, 软件修补另通过. [精确机器汇总](../research/artifacts/lean-development-20261008/verification-v3/development-result.json)、[后续语义绑定](../research/artifacts/lean-development-20261008/semantic-review-v3/binding-results.json) 和 [配对/重放](../research/artifacts/lean-development-20261008/README.md) 分开保存. 没有14份独立子引理机器回执.

正式入口构建成功; 默认旧全库构建因受保护 B3 草稿未闭合注释失败; SLDrafts 未单独构建. 原53份SL源保持, 原默认范围未缩小. 本轮没有工具库/canonical 接收、安装或发布. 旧历史批准标签不继承到新版本, 当前增量不等于完整模型或问题链闭合.
<!-- lean-joint-current:end -->

## 2026-09-26 第十二轮局部形式化

新增 [AuditRound12.lean](SL/AuditRound12.lean): 对任意自然数 n（含0）和实矩阵，建立真实配对/递增坐标 Equiv、反转与交错符号、基的 Gram 矩阵、sqrt(2) 归一化、原 K 与 SKS 的镜像压缩交换、奇秩一项存留及 n=1 反例。22 个作者定义/缩写，10 个主要定理含九项根，完整导出59声明。独立完整盲读与另一个新会话的实际 Lean 执行/契约比对通过；公理闭包仅 propext、Classical.choice、Quot.sound。首轮含省略号的导出和 INCOMPLETE 回执保留。见[第十二轮报告](../reports/proof-audit-round12-20260926/REPORT.md)。

压缩交换不以 K 对称或与反转对易为前提；不变子空间分块另需对易。新文件补上自身配对模型到递增坐标的桥梁，不追改旧源或宣称旧命题新增全模型认证。未形式化 Green/ODE、相位单调性、数值 Python、惯性指标/Sylvester 定律或全局 G1。原52份SL源和依赖保持原字节，未作全库Lake构建或canonical接收。

## 2026-09-26 第十一轮局部形式化

新增 [AuditRound11.lean](SL/AuditRound11.lean): 成对实坐标中的反射/和差变换、条件反对易交叉块和对易对角块、detJ=(-1)^n detC detD、仿射反射增量, 以及显式偶/奇边界矩阵的行列式与唯一实修正. 14个具名定理含13项显式合取根, 12个定义/缩写, 全部导出37项声明. 37项盲读与另一个全新会话的实际重编译、精确根/公理检查及语义比对分别通过. 根公理仅propext、Classical.choice、Quot.sound. 见[第十一轮报告](../reports/proof-audit-round11-20260926/REPORT.md).

`Fin n ⊕ Fin n`的第二半按镜像配对顺序, 不是直接递增的物理接口索引; 此置换桥梁尚未形式化. JP=-PJ是条件. 边界矩阵由条目定义, 未形式化其多项式迹来源、复数桥梁、Sobolev核心、临界迹或余有限分类. 没有完整ODE/Python形式化、全库Lake构建或canonical接收; 原51份SL源保持原字节. 历史条目保留其当时范围.

## 2026-09-25 第十轮局部形式化

新增 [AuditRound10.lean](SL/AuditRound10.lean)：真实 Fin(2*n) 坐标反转、互补正交投影、仿射反射扰动，以及非负半轴上显式连续/严格单调/逐项括区前提下的唯一相位根与指标排序。22个具名定理、6个定义/缩写，完整导出38项声明（含辅助项），21项显式合取根。Windows PE Lean4.31.0的固定快照精确根检查、三个错误目标及其否定正证明、全声明盲读和另一个新会话的实际重编译/语义检验分别留证。根公理仅propext、Classical.choice、Quot.sound。见[第十轮报告](../reports/proof-audit-round10-20260925/REPORT.md)。

相位条件仍是前提；指标可包含0且可跳号，逐项括区不可省略。未形式化Sturm ODE、相位提升、谱指标识别、比较界、浮点/区间误差、Python实现、物理接口可行性或全局极值。保留原50份SL源码及原环境字节，未运行全工程Lake build。首次根检查因开发目录变化被判stale，原记录不改写。


## 2026-09-23 第九轮局部形式化

新增[AuditRound9.lean](SL/AuditRound9.lean): 全维有限实向量的积分法向量投影代数、零法向量与幂等性、线性泛函归一化的核修正、真实2×2归一化矩阵的J共轭与任意n乘积反射、从状态相似变换到物理F的频率因子及内部零点等价. 文件含25个具名定理和13个定义/缩写, 验收根为15项合取, 机器导出59项声明(含辅助项). 作者实跑与另一新目录的独立执行均通过, 三类错误目标均拒收; 全部59声明盲读及另一新会话的语义/执行验收均 APPROVED, 精确证据与边界以[第九轮报告](../reports/proof-audit-round9-20260923/REPORT.md)为准.

使用固定Windows PE Lean4.31.0及原Mathlib依赖, 根闭包只含propext、Classical.choice、Quot.sound. 未形式化从积分到有限法向量的解析识别、本征函数可微性、无限谱展开/Green核、ODE传输矩阵来源、2n根计数、候选极限或全局极值; 可选的块宽加权投影未在新文件覆盖. 49份旧SL源码和原环境保留字节, 未执行全工程Lake build.

旧ReflectionSymmetry.lean证明的是固定omega参数下的矩阵恒等式. 对文稿中omega(y)=y/(s*t)的物理函数, 严格对称的是omega*F; F(pi-y)=y/(pi-y)*F(y). 本轮新增文件补上该代数桥接, 旧文件保持历史原字节.

## 2026-09-22 第八轮局部形式化

新增[AuditRound8.lean](SL/AuditRound8.lean): 显式谱上界前提下的相位反例界、真实三角根与S的代数桥接、固定u系数恒等式及驻点系数正性、0.8256有理比例、B/D曲边漏区的明确见证. 九合取根契约、47项实际公开声明(含编译器辅助声明)、传递公理、正对照和三个错误目标均留有实际新编译及独立复核. 精确次数和环境身份见[第八轮报告](../reports/proof-audit-round8-20260922/REPORT.md).

谱min-max仍为显式前提; 完整相位速度/T1证明、隐函数展开和余项、全域连续覆盖并未全部形式化. 保留48份旧SL源及原环境字节, 本轮没有运行全项目Lake build.


## 2026-09-21 第七轮局部形式化

新增[AuditRound7.lean](SL/AuditRound7.lean). 实际编译、完整声明与定义、根目标传递公理、正负对照和新隔离会话复核的精确范围见[第七轮报告](../reports/proof-audit-round7-20260921/REPORT.md). 这些局部代数/三角与显式条件化导数接口, 不等于完整Volterra端点估计、谱扰动正则性或无限维min-max极限已经形式化. 旧Lean源与环境配置未修改, 本轮未运行全工程Lake build.

## 2026-09-21 第六轮审计的局部形式化

新增[AuditRound6.lean](SL/AuditRound6.lean)及材料化复合根, 覆盖实多项式原稀疏族补x²,x³后的全指标代数张成、稀疏包缺x²、实际四迹线性映射、4×4矩阵/行列式15360/两侧逆、任意多项式残差修正、p6-(7/2)p4抵消与二维内积检测反例. 使用Windows PE Lean4.31.0经WSL执行, 旧AuditRound5依赖从原字节源码重新编译, 不靠旧项目对象替代. 实际类型与公理导出、精确根契约、正负对照、独立执行、盲回译和另一会话语义核查分别留证. [第六轮报告](../reports/proof-audit-round6-20260921/REPORT.md)记录精确身份和回执.

没有形式化复Sobolev空间、四迹连续性、图核心/谱截断收敛、7/2阈值的渐近分析、无限维密度或加权无穷级数反例. 代数零迹不自动等于无界算子域成员性. 原46个SL源码、lean-toolchain、lakefile.lean和lake-manifest.json保持原字节, 本轮未重建全部Lake工程. 旧ProjectionDensity.lean只证明连续满射传递已知密度的正确抽象核, 不能替代被本轮反证的稀疏族总性前提.

## 2026-09-21 第五轮审计的局部形式化

新增`SL/AuditRound5.lean`的37个定理、22个定义. 实际Windows PE Lean4.31.0经WSL调用, 在协调器新目录重编译, 根对象及声明/定义导出一致. 59项声明具有逐项传递公理证据; 3712模块、14844个导入工件和11个运行时文件重核, 新根对象另计. 正对照、精确根契约及错误等式/预期类型负对照均获得预期结果. 独立盲回译通过; 另一个无状态验证者亲自重编译并完成196项检查, 导出完全一致, 新根对象因物理源/输出路径而另有哈希. 随后的新会话核对语义及实际独立执行证据通过. 首轮执行义务INCOMPLETE和依赖检验隔离失败均原样保留. [第五轮报告](../reports/proof-audit-round5-20260921/REPORT.md), [精确契约](../research/artifacts/proof-audit-round5-20260921/lean/CONTRACT.md).

范围限定为实际实多项式的值/导数迹、Krein残差、高阶代数线性包、1+X反例、端点矩阵/两侧逆与保整除修正, 以及假设包含零迹核时的迹提升分解. 没有把核包含假设形式化为余有限族的解析结论. 复Sobolev域、Green积分、截断逼近、尾部消元等式、连续迹与闭包分类仍由独立解析证明负责. 原45份SL源文件保持原字节, 本轮未作完整Lake构建. 下方历史“原生Lean”只说明执行了真实编译器, 不据此推断其平台为Linux.

## 2026-09-21 第四轮审计的局部形式化

新增 `SL/AuditRound4.lean`: 41个定理、23个定义. 原生Lean4.31.0编译, 四个依赖与新根文件在协调器新目录重编译, 根对象和四份声明/定义导出字节一致. 两个错误公式负对照均在False处失败, 正对照及输入契约检查通过. 实际加载3217个模块, 12853个工件与10个运行时文件的哈希已复核; 目标闭包仅含propext、Classical.choice、Quot.sound, 无sorryAx或unsafe. 具体独立盲读与语义审计回执见 [第四轮报告](../reports/proof-audit-round4-20260921/REPORT.md).

覆盖差分因子化、任意域上的有限重构与双向降阶, 两种奇偶系数在有理数上的实际阶乘桥接, 归一化但有零项的反例, 漏列参数见证、低模态的代数差及余项无界反例族. 有理数桥接不等于全部实数参数已形式化; 低模态代数式没有替代Legendre正交、Gram-Schmidt或范数积分. 无穷尾级数、Sobolev/商收敛、最小解、K(c)、解析渐近及完整有理分类仍属解析证明范围. 详见 [逐声明契约](../research/artifacts/proof-audit-round4-20260921/lean/CONTRACT.md).

原44个SL源文件字节不变. 四个旧依赖只在外部副本中收窄import, 数学正文原样并重新编译, 实际依赖绑定已保存. 本轮没有构建原广泛导入的全工程, 不更新历史全库扫描数字为当前认证结论. 下方旧定理编号和构建结果保留当时语境, 当前修订以本轮契约和报告为准.

## 2026-09-20 第三轮审计的局部形式化

新增 `SL/AuditRound3.lean`: 24 个定理、10 个定义. 原生 Lean 4.31.0 编译及协调器在新输出目录中的重放均通过, 实际声明、定义闭包和根编译对象的字节一致; 两个旧公式负对照均编译失败. 当前声明的传递公理限于 `propext`, `Classical.choice`, `Quot.sound`.

覆盖范围是一般递推分解、全指标单调性与乘积下界、明确 B=0 的乘积等式、A=3/B=2 的全指标指数反例、实际扰动系数差, 以及 P2 相关有理恒等式. P2 积分识别、无穷级数分类、Hilbert 空间完备性、全指标扰动充分界与商空间谱截断没有在本模块中形式化. 43 个既有 SL 源文件保持原字节, 本轮未重建全库.

独立盲回译与语义对照的实际结果见 [第三轮报告](../reports/proof-audit-round3-20260920/REPORT.md), [局部目标](../research/artifacts/proof-audit-round3-20260920/lean/contract.md) 和对应原生回执. 旧 `Stability.lean` 的 `sharpB` 本来就定义为 0, 因而其历史编译通过不能支持旧文稿对一般 B>=0 的错误扩展.

## 2026-09-20 第二轮审计的局部形式化

新增 `SL/AuditRound2.lean`: 25 个局部定理, 实际 Lean 4.31.0 编译与逐声明传递公理检查;
另有 5 个外部桥检查既有 SL 定义. 主目标的协调器重放退出 0, 旧 K1 终端差分为零的负对照退出 1.
无状态盲回译曾因两个隐藏载体类型缺失返回 INCOMPLETE; 补出实际显式类型后交由另一新会话复核.
准确命题、原生回执、语义对照及信任范围见 [第二轮报告](../reports/proof-audit-round2-20260920/REPORT.md)
与 [局部形式化目标](../research/artifacts/proof-audit-round2-20260920/lean/contract.md).

这些片段覆盖 K1 终端代数、有符号导数接口、仿射 c² 缩放以及候选达到与全局界的逻辑区别.
它们没有形式化 K(1)=e/4 的极限、完整 MW 谱论链、首对全局变分最优性或整个项目.
下面的旧构建计数与单 agent 自审记录属于历史证据, 不等于本轮重新检查全部历史 Lean 代码.


> 结论先行: **没有全部形式化**. 截至目前 (2026-08-13, 会话 102) 已形式化 28 个文件, 覆盖
> H^2 完备性证明线 (矩跳跃 + 增长引理 + K_c 恒等式 + 缩放 + 矩上界 + 湮灭 + Weierstrass 收尾),
> H^3 线代数核心、解析 H1 矩上界与 FTC 胶水 (H1 内积识别/正定核心), 比值上确界证明线的核心三角闭式,
> 稳定性门槛线 (Thm 2.2 泛函核心 + Thm 2.3 尖锐性级数),
> 以及三阶递推线 (一般框架/比值映射等价/精确降阶 + 偶奇族闭式/固定点轨迹/比值恒等式 + 积分解分类方向 + 变差常数/第三解),
> H^s 显式正交系的传输约化 (Q_n=K_c^{-r} P_n/K_n 的正交/次数约化 + Legendre 闭式 + aSeq 递推), Krein c->0 退化极限的多项式级与 n>=4 一般 Θ 增长, 比值证明线的平衡相位三角闭式与三段转移矩阵/secular 方程, 固定 n 交替配置的 J-共轭反射对称 F_n(pi-y)=F_n(y), 以及稠密性准则的稀疏基矩刻画 (正交性 <=> M_0=M_1=0, M_{2m}=mM_2, M_{2m+1}=mM_3), 间距线 n=1 对称线的代数核心 (SymlineTensionRatio: P1/P2 比较引理, FeEquiv<0 <=> rho<1 等价与张力比链 rho<=rho0; 会话 100 补 gamma_0* 存在性/位置与 Lemma ys2 证书自由形式化; 会话 101 补源 4.2-4.3 节 P1/P2 对数导数界与 W0 引理的证书自由代数核心 (SymlineKeyLemma); 会话 102 补 4.4 节 KEY LEMMA 装配核心 (SymlineUniqueZero:
> 唯一零点存在/唯一与符号结论的证书自由装配, 端点符号/相位分支/导数恒等式为分析钩子).
> 其余已证定理 (H^3 算符级等距同构 K_c: H^3->H^1, H^s 显式正交系的算符级等距与完备性, MW 重证, 间距线等) 仍有待形式化.

## 1. 已形式化并通过机器验证

| 文件 | 覆盖内容 | 源文档 | 验证 |
| --- | --- | --- | --- |
| `SL/MomentGrowth.lean` | 矩跳跃增长引理: 对 c>0, 递推 c u_j = A_j u_{j-1} - B_j u_{j-2} (A_j=2j(2j-1)+cj/(j-1), B_j=2j(2j-3)) 的解满足 u_j>0, u_j<=u_{j+1}, u_j >= (4/c)^(j-1) j! | `docs/SL_h2_completeness_proof.tex` (增长引理) | lake build 绿; sorry/axiom 0 |
| `SL/BalancedPhase.lean` | 平衡相位闭式核心: theta=arccos(s/(s+1)) 满足 sup 配置 secular 方程; arccos(-s/(s+1))=pi-theta; nu(R) 闭式; (0,pi) 内 secular 根恰为 theta/pi-theta; tan^2 phi=s(s+2) (Keller inf); lambda1/lambda2 相位恒等式 | `docs/SL_ratio_proof.tex` 第 3 节, `tools/balanced-phase.md` | lake build 绿; sorry/axiom 0 |
| `SL/TransferMatrix.lean` | 比值证明线转移矩阵/secular 核心: supM1/supM2/supM3 ([1,R,1] 三段矩阵), infM1/infM2/infM3 ([R,1,R] 三段矩阵), sup/inf top-right 乘积闭式与 Dirichlet 条件等价, theta/pi-theta/phi 满足矩阵 Dirichlet 条件, 平凡不等式 λ_{n+1}<=λ_{2n} 的严格单调序列版本 | `docs/SL_ratio_proof.tex` 第 1-3 节 | lake build 绿; sorry/axiom 0; 转移矩阵到特征值的谱论连接未形式化 |
| `SL/ReflectionSymmetry.lean` | 固定 n 交替配置反射对称 (J-共轭): J=diag(1,-1), Tcell/Tend/M/F; J_Tcell/J_Tend (单块 J-共轭), J_conj_pow (矩阵幂共轭), M_reflection (M_n(pi-y)=-J M_n(y) J), J_conj_entry, F_reflection (F_n(pi-y)=F_n(y)) | `docs/SL_fixed_n_supremum.tex` 定理 "反射对称" | lake build 绿; sorry/axiom 0; 形式化固定 ω 参数的矩阵版本, 源中变化ω的物理F不能据此宣称值对称; 第九轮AuditRound9补齐归一化/物理频率因子代数桥接, 谱论连接仍未形式化 |
| `SL/DensenessCriteria.lean` | 稠密性准则的稀疏基矩刻画 (R 上): moments M_k=M(X^k); sparse_even_apply/sparse_odd_apply (pEvenR/pOddR 的矩展开), even/odd_moments_of_orthogonal (正交性 => M_{2m}=m M_2, M_{2m+1}=m M_3) 与 even/odd_orthogonal_of_moments (反向), sparse_moment_characterization (定理 2 的 iff) | `docs/SL_denseness_criteria.tex` 定理 2 (矩刻画) | lake build 绿; sorry/axiom 0; Hilbert 空间与稠密性收尾未形式化 |
| `SL/SymlineUniqueZero.lean` | 对称线 KEY LEMMA 装配核心 (源 4.4 节 thm:keylemma): Fe/Mf 定义与 Mf_pos, FeHalf_neg (端点 (ii) 代数核心), FeZero_limit_pos (端点 (i) 极限值), positive/negative_of_no_zero_and_pos (零免费上符号恒定), existsUnique_zero_signs_of_nonneg_mono (通用分析装配: 右极限正 + IVT 存在性, 极大点/左右斜率极限 + ge_of_tendsto 唯一性, 符号结论), Fe_deriv_neg_of_nonneg (eq:mono 蕴含, 由 Fep_lt_zero_of_nonneg), keylemma_concrete (具体 KEY LEMMA, 分析钩子隔离为假设) | `docs/SL_gap_n1_symline_proof.tex` 4.4 节 (KEY LEMMA) | lake build 绿 (8586 jobs); sorry/axiom 0; 端点符号/相位分支/导数恒等式为文档钩子未形式化 (文件头诚实标注); 义务级独立复核未执行 |
| `SL/SymlineTensionRatio.lean` | 间距线 n=1 对称线代数核心 (R 上): Phi/Mf/FeEquiv/Delta/T/rho 定义, Phi_nonneg/Phi_eq (Phi 闭式), P1 (u<=tan u => c/(q+c)<=t/(y+t), c=arctan(q*t)/y) 与 P1_tan, FeEquiv_eq (对称线公分母形式), FeEquiv_iff_rho_lt_one (FeEquiv<0 <=> rho<1, Delta>0), p/Q0/rho0 定义, P2 (s1^2*s2^2*T/Delta*(1-q^2)<=Q0, 三正项分解 E0/y^2=cos^2γ(p-A^2)+cos^2A(y^2s2^2-p)+cos^2A*A^2*cos^2γ, 对一切实数 q 成立) 与 tension_ratio_chain (rho<=rho0, 由 P1+P2), exists_gamma_star/GammaStar (tan γ=2(π-γ)/3 在 (π/4, 9π/20) 的 IVT 根) 与 ys2_of_ge_gamma_star (Lemma ys2 严格形式 p<(π-γ)^2*sinγ^2, strictConcaveOn_f/f_pi_div_four_gt: 严格凹 + 弦界, 只用 γ_0*>π/4) | `docs/SL_gap_n1_symline_allR_proof.tex` (引理 P1/P2 + 张力比链) | lake build 绿; sorry/axiom 0; 源 γ_0* 有理位置证书 (交替级数) 未复刻, 以 IVT + 严格凹弦界替代 (audit_report §16); 义务级独立复核未执行 |
| `SL/SymlineKeyLemma.lean` | 对称线 KEY LEMMA 代数核心 (源 4.2-4.3 节): q0=sqrt(2/3)/Gamma0/gamma0/W0/Phi/G 定义, q0 定位 (4/5<q0<5/6), Gamma0 定位 (0<Gamma0<π/2-4/9) 与 cos Gamma0/cot Gamma0>1/2/cot 反单调, W0 引理 (0<γ<=Gamma0 时 W0 γ<4q0/3, 证书自由), P1_bound (G<=-(6√6-6)/5<-4/3), P2_bound (-4/3<G(π-γ), 以 γ<=Gamma0 为假设), P1_neg/P1_lt_P2/Fep_lt_zero_of_nonneg (KEY LEMMA 单调步), gamma0_mono (γ_0(q)<=Gamma0) | `docs/SL_gap_n1_symline_proof.tex` 4.2-4.3 节 (P1/P2/W0) | lake build 绿 (8583 jobs); sorry/axiom 0; 相位分支约化 γ=π-α2(c)<=γ_0(q) 为文档钩子未形式化 (文件头诚实标注); 义务级独立复核未执行 |
| `SL/KcPolynomial.lean` | K_c 作用在 H^2 多项式基的系数恒等式: K_c p_{2n}=c x^{2n}-A_n x^{2n-2}+B_n x^{2n-4}, 奇次同理; A_n-B_n=4n+cn/(n-1) | `docs/SL_h2_completeness_proof.tex` 引理 4.1 | lake build 绿; sorry/axiom 0 |
| `SL/StabilityGrowth.lean` | 定量增长引理 (一般系数): 对任意 `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` (含 R, Q), B_m>=0 且 A_m-B_m>=c_0 时递推解 u_m 单调且 u_m >= prod_{k=2..m}(A_k-B_k)/c_0 = prod (1+eps_k), eps_k=(A_k-B_k-c_0)/c_0>=0 | `docs/SL_stability_moment_jump.tex` 定理 2.1 (定量增长引理) | lake build 绿; sorry/axiom 0; 审计见 audit_report.md (O1-O5) |
| `SL/MomentRecurrence.lean` | 线性泛函矩递推 + 缩放引理 (Q 上): M(K_c p_n)=0 => mu_0=mu_1=0, 偶/奇矩跳变递推 c mu_{2n}=A_n mu_{2n-2}-B_n mu_{2n-4} (奇次用 A'_n,B'_n), 且 mu_{2m}=mu_2 u_m, mu_{2m+1}=mu_3 u'_m (自由参数仅 mu_2/mu_3) | `docs/SL_h2_completeness_proof.tex` 第 3.2 节, `tools/left-definite-moment-recurrence.md` | lake build 绿; sorry/axiom 0; 审计见 audit_report.md (O6-O12) |
| `SL/MomentBound.lean` | L2 矩上界: |mu_k| <= ||g||_2 * sqrt(2/(2k+1)) (Cauchy-Schwarz 二次型技巧, C = integral x^(2k) > 0 无退化情形); integral_{-1}^1 x^(2k) = 2/(2k+1) | `docs/SL_h2_completeness_proof.tex` 3.3 节 (矩为零) | lake build 通过, sorry/axiom 0; 审计 audit_report.md (O13-O16) |
| `SL/Completeness.lean` | H^2 完备性收尾 (R 上): 线性泛函 M(p)=∫g·p, 偶/奇矩递推, mu_0=mu_1=0, 缩放 mu_{2m}=mu_2 u_m, sqrt(2/(4m+1))->0 湮灭 mu_2=mu_3=0, 全矩为零, Weierstrass 稠密 => ∫g^2=0 => g=0 a.e. | `docs/SL_h2_completeness_proof.tex` 3.3-3.4 节 | lake build 通过 (8566 jobs), sorry/axiom 0; 审计 audit_report.md (O17-O24) |
| `SL/TransferOperator.lean` | H^s 线第一步: 传输算子闭式. transferPoly c r k = K_c^{-r} x^k 的闭式 (系数 transferCoeff = binom(r+j-1,j) k!/(k-2j)!/c^(r+j)); KcR_transferPoly (K_c T_{r+1,k} = T_{r,k} 递推), transferPoly_zero, transferPoly_eq_split, coeff_transferPoly/natDegree_transferPoly, KcR_inj (c≠0 时 K_c 多项式空间单射), KcR_inv_left/right (K_c 双射, 逆 = KcR_inv), KcR_inv_iter_X_pow ((KcR_inv)^[r] X^k = T_{r,k}) | `docs/SL_hs_orthogonal_systems_proof.tex` 第 3 节 | lake build 绿 (8561 jobs), sorry/axiom 0 |
| `SL/HsOrthogonalSystems.lean` | H^s 线第二步: 传输约化 (R 上, 多项式级). Legendre 闭式 legendreClosed (源 (11)) 与 natDegree_legendreClosed (deg P_n = n); Krein-Sobolev 系数序列 aSeq (源 (9), 基值 a_0..a_3=1, a_4=1+15/c); 传输机制 KcR_iter_inv_iter (K_c^r K_c^{-r}=id, Function.LeftInverse.iterate), KcR_inv_zero/KcR_inv_iter_zero, natDegree_KcR/KcR_inv/iter_KcR_inv (deg 保持); 传输配对 hsPairingEven/hsPairingOdd (H^{2r}/H^{2r+1} 配对) 与 qnEven/qnOdd (Q_n^{(2r)}=K_c^{-r} P_n, Q_n^{(2r+1)}=K_c^{-r} K_n); 约化定理 hs_even_pairing/hs_odd_pairing (正交性归约为经典系), hs_even_deg/hs_odd_deg (deg Q_n = n), 组装 hs_even_main/hs_odd_main (以 LegendreFacts/KreinSobolevFacts 为假设) | `docs/SL_hs_orthogonal_systems_proof.tex` 第 3-4 节 | lake build 绿 (8575 jobs), sorry/axiom 0; Legendre 正交性与 Krein-Sobolev 正交性/规范因子为文献事实 (假设接入, 文件头诚实标注); 算符级等距与完备性未形式化 |
| `SL/H3Completeness.lean` | H^3 线代数核心 (R 上, 复用 Completeness 系数族): M_0=M_1=0, 偶/奇二阶跳变递推 c M_{2m}=A_m M_{2m-2}-B_m M_{2m-4}, 缩放 M_{2m}=M_2 u_m, 超阶乘增长 u_m >= (4/c)^(m-1) m! (StabilityGrowth.product_growth 统一覆盖两组系数), 湮灭 M_2=M_3=0, all_moments_zero_of_orthogonal (解析 H1 上界为假设 hbdE/hbdO), h1_moments_zero_of_orthogonal (用 H3MomentBound 的具体上界实例化, 闭合 H^3 矩全零) | `docs/SL_h3_completeness_proof.tex` 第 3-6 节 | lake build 绿, sorry/axiom 0; 等距同构 K_c: H^3->H^1 未形式化 |
| `SL/H3MomentBound.lean` | H^3 线解析 H1 矩上界 (R 上, 积分形式, 源文档第 5 节引理 6): 边界差泛函 delta p=p(1)-p(-1) (delta X^{2m}=0, delta X^{2m+1}=2), h1MomentFunctional M(p)=∫wd·p'+c∫w·p-(1/2)·delta p·∫wd, M(X^{2m})=momentsEven / M(X^{2m+1})=momentsOdd 恒等式, sqrt 初等估计 ((2m)√(2/(4m-1))≤2√m, (2m+1)√(2/(4m+1))≤3√m, √(2/(4m+1))≤√2·√m, √(2/(4m+3))≤√2·√m, √2≤√2·√m), Cauchy-Schwarz 矩上界 |M_{2m}|≤(2‖wd‖₂+c√2‖w‖₂)√m 与 |M_{2m+1}|≤((3+√2)‖wd‖₂+c√2‖w‖₂)√m | `docs/SL_h3_completeness_proof.tex` 第 5 节 (引理 6) | lake build 绿, sorry/axiom 0 |
| `SL/H1Isometry.lean` | H^3 线胶水 (R 上, 具体泛函): FTC 恒等式 ftc_delta (MomentBound.moments wd 0 = w 1 - w (-1), integral_deriv_eq_sub' 接入), H1 内积 h1Inner 与 h1MomentFunctional 的识别 (h1Inner_eq_h1MomentFunctional), 正交传输 h1Inner_moments_zero_of_orthogonal / h1Inner_eq_zero_of_orthogonal (isometry-transport 步骤), 正定核心 moments_zero_sq_le / delta_sq_le_two_int_sq ((Δw)^2<=2∫wd^2) / h1NormSq_nonneg / h1NormSq_eq_zero_imp_sq_int_zero / h1NormSq_eq_zero_imp_ae_zero (w=0 a.e.) | `docs/SL_h3_completeness_proof.tex` 第 2/4/6 节 | lake build 绿, sorry/axiom 0; 算符级等距 (双射/谱) 与 H^1 稠密性未形式化 (文件头诚实标注) |
| `SL/Stability.lean` | 稳定性定理 Thm 2.2 (R 上泛函核心): 发散对数和 (1/2)Σmin(eps_k,1) → 超多项式增长 (superpolynomial_of_divergent_sum/logsum), 多项式界湮灭 (annihilate_of_superpolynomial/divergent_sum), 偶/奇矩递推 + 湮灭 + 多项式上界 → stability_moments_zero (矩全零); 尖锐性 (明确 sharpB=0 的 C/k 模型, 不覆盖一般 B>=0): sharp_product_eq (乘积闭式) + sharp_recurrence (递推) + sharp_poly_bound (多项式增长) + sharp_term_bound/sharp_series_summable (β>C+1/2 级数收敛) | `docs/SL_stability_moment_jump.tex` 增长充分性与 B=0 模型; 旧定理号已变 | 历史 lake build 绿 (8569 jobs), sorry/axiom 0; 本轮未重建此旧模块 |
| `SL/ThirdOrderClassification.lean` | Theorem 1 反向 (分类方向): 若比值轨迹 e_j=1+beta/(2j) 对一切 j>=3 精确, 则偶族 beta in {1,-1}, 奇族 beta in {3,1}; 证明 = 在 j=3,4,5 三指标上通分消分母 + 提取因子 (beta-1)(beta+1) / (beta-3)(beta-1) + 相邻三点消去 | `docs/SL_third_order_recurrence_theory.tex` 定理 1 (反向) | lake build 绿; sorry/axiom 0; TEven/TOdd 分子由符号计算导出并如实声明 (文件头注释) |
| `SL/ThirdOrder.lean` | 三阶递推一般理论 (任意域): IsSolution/ratioMap 框架, Lemma 1 (fixed_point_iff: 序列 E 满足递推 <=> 连续比值 e_j=E_j/E_{j-1} 满足固定点方程 e_j=F_j(e_{j-1},e_{j-2})), Theorem 3 前向 (reduction: 差序列 s_j=r_j-r_{j-1} 满足二阶递推) | `docs/SL_third_order_recurrence_theory.tex` 第 2-4 节 (Lemma 1 + Theorem 3 前向) | lake build 绿; sorry/axiom 0 |
| `SL/ThirdOrderClosedForms.lean` | Theorem 2 闭式验证 (偶族 mu+=(2j+1)!/c^j, mu-=(2j)!/c^j; 奇族 mu+=(2j+3)!/(6(j+1)c^j), mu-=(2j+1)!/c^j 逐项满足三阶递推) + 固定点轨迹充分方向 (e_j=1+beta/(2j), beta in {1,-1}/{3,1}, 乘法与 ratioMap 形式) + 比值恒等式 (偶 mu-/mu+=1/(2n+7), 奇 =3/(2n+9)) | `docs/SL_third_order_recurrence_theory.tex` 定理 1 (充分方向) + 定理 2 | lake build 绿; sorry/axiom 0; 分类方向 (Theorem 1 反向) 由 ThirdOrderClassification.lean 形式化 |
| `SL/ThirdOrderMinimal.lean` | 定理 5 变差常数和式 + 定理 3 反向 (任意域): IsSolution2/Acoef/Bcoef 命名系数, 变差权重 W (w_2=1, w_j=-B_j*s_{j-2}/s_j*w_{j-1}, n+3 下标), sumW/sInd, variation_constant_solution (sInd 满足 (4)), casoratian_sInd/casoratian_prop (离散 Wronskian 闭式 C_j=-s_j*s_{j-1}*w_j 与传播 C_j=-B_j*C_{j-1}), lin_indep_sInd (s_2*s_3*w_3!=0 => s 与 sInd 线性无关), withInitial/reduction_converse (z_j=E_j*(r_1+Σ_{k=2..j} s_k) 满足 (2)), zInd_solution (z^ind 构造); 三解 {E+,E-,z^ind} 的 3x3 Casoratian 非零为源中数值证据, 未形式化 | `docs/SL_third_order_recurrence_theory.tex` 定理 5 + 定理 3 反向 | lake build 绿 (8576 jobs), sorry/axiom 0 |
| `SL/KreinDegenerateLimit.lean` | Krein c->0 退化极限 (多项式级): c=0 配对 pair0 与 radical_pair0 (pair0 f f = 0 <-> f in span{1,x}: 积分非负零 + 开区间点态零 + 无穷根 + 导数为常数 => 仿射), K_0..K_4 低模范数闭式 (kS_norm_zero..four, ||K_4||^2=(2c+240+5040/c+28350/c^2)/9), ||K_4||^2 -> atTop (c->0+, tendsto_norm_four_atTop, 主导 3150/c^2), span 分解 poly_mem_span_quotient (Theorem complete (a): Pi = span{1,x} + span{S_2..S_N}, 强归纳 + 前导项消去) | `docs/SL_krein_c0_limit.tex` (Theorem radical/low/high/complete (a), 多项式版本) | lake build 绿; sorry/axiom 0; 商空间级 (quotient/unit/complete (b)-(d)) 未形式化 (文件头诚实标注) |
| `SL/KreinHighGrowth.lean` | Krein c->0 一般高阶增长 (Theorem "high" 一般部分): aSeq_rec (递推 (19)), aSeq_nonneg_step_ge (逐奇偶类非负/单调), aSeq_lower_step / aSeq_upper_step (一步上下界), lower/upper Even/OddProd (显式乘积常数), aSeq_lower_even/odd 与 aSeq_upper_even/odd (a_n = Theta(c^{-(n-2)/2}) 偶 / Theta(c^{-(n-3)/2}) 奇), norm_even_ge/norm_odd_ge (范数下界), tendsto_norm_even/odd_atTop 与 tendsto_norm_atTop (每个 n>=4 的 ||K_n||^2 -> +infinity) | `docs/SL_krein_c0_limit.tex` (Theorem "high" 一般部分) | lake build 绿; sorry/axiom 0; 商空间级 (quotient/unit/complete (b)-(d)) 仍未形式化 (文件头诚实标注) |

| `SL/ProjectionDensity.lean` | DensBC O1 Theorem 1 的抽象核: 连续满射把稠密集映到像中的稠密集; 正交投影到闭子空间是连续满射, 故稠密集的投影像在子空间中稠密 | runs/rigorous-open-math-research/R-20260816T000000Z-densbc-o1/candidate_proof.md Theorem 1 | lake build 通过, sorry/axiom 0 |
| `SL/DensBCEmpty.lean` | DensBC O1 Lemma 6.1 的抽象核: 空候选族 Q_sp 的闭包张成空间为 {0}; 若空族在 V 中稠密则 V = {0} | runs/rigorous-open-math-research/R-20260816T000000Z-densbc-o1/candidate_proof.md Lemma 6.1 | lake build 通过, sorry/axiom 0 |

待形式化/待 scaffold: DensBC O1 剩余核心 `O1'` (矩可实现/成员步) 尚未搭建
Lean scaffold; 注册点: `runs/.../R-20260816T000000Z-densbc-o1/formalization_progress.md`.
机器验证证据: `run-manifest.json` (lean 4.31.0 / mathlib v4.31.0, 28 个 SL/ 下 .lean 文件
共 27 个扫描 (含 lakefile.lean), sorry/admit/axiom 命中 0, lake build exit 0, 8586 jobs). 义务级审计: `audit_report.md` +
`verification.json` (会话 66-69, 单 agent 自审计, 24 项义务 O1-O24 全部 FAITHFUL 或
MINOR_PARAPHRASE, 无关键错误; 独立第三方复核未执行, 见审计报告独立性说明).

## 2. 完整状态矩阵 (源文档 -> 结果 -> 形式化状态)

源状态标注: 已证 = 项目文档声明严格证明; 部分 = 部分证明/结构结果; 数值 = 数值强猜想; 汇总 = 综述.
形式化状态: 未开始 / 部分 (列出已覆盖片段) / 完整.

| 源文档 | 主要结果 | 源状态 | 形式化状态 |
| --- | --- | --- | --- |
| SL_h2_completeness_proof.tex | {p_n} 在 H^2[-1,1] 解析完备 (等距 K_c + 矩跳跃 + 增长引理 + Weierstrass) | 已证 | 部分 (代数形式化线): 增长引理 (MomentGrowth/StabilityGrowth) + K_c 恒等式 (KcPolynomial) + 矩递推/缩放 (MomentRecurrence) + 矩上界 (MomentBound) + 湮灭/Weierstrass 收尾 (Completeness); 等距同构 K_c: H^2->L^2 与 L2 稠密扩展未形式化 (O16 记录缺口) |
| SL_h3_completeness_proof.tex | H3 主结论及 0<=s<=3 的条件传输; 任意阶推广已撤回 | 已证 | 部分: 矩跳变+缩放+超阶乘增长+湮灭代数核心 (H3Completeness) + 解析 H1 矩上界 (H3MomentBound, Cauchy-Schwarz, 已接入 all_moments_zero_of_orthogonal 的 hbdE/hbdO) + FTC 胶水与 H1 内积识别 (H1Isometry: ftc_delta, h1Inner_eq_h1MomentFunctional, 正交传输, 正定核心); 剩余: 算符级等距同构 K_c: H^3->H^1 (双射/谱) 与多项式在 H^1 稠密性未形式化 |
| SL_hs_orthogonal_systems_proof.tex | 抽象多项式传输公式; 真正算子幂域的全阶多项式基解释已撤回 | 旧解释 SUPERSEDED | 部分: 传输算子闭式与 K_c^{-1} 迭代 (TransferOperator) + 传输约化机制与组装 (HsOrthogonalSystems: Q_n=K_c^{-r} P_n / Q_n=K_c^{-r} K_n 的正交与次数约化, Legendre 闭式 deg P_n=n, aSeq 递推; Legendre/Krein-Sobolev 正交性以 LegendreFacts/KreinSobolevFacts 假设接入); 算符级等距与 H^s 完备性未形式化 |
| SL_fractional_left_definite.tex | 完整谱系与精确成员阈值; H3 前提下 0<=s<=3 稠密, 3<s<7/2 开放 | 已证 | 未开始 |
| SL_denseness_criteria.tex | 一般稠密性准则: 一阶矩准则 + 临界指数 | 已证 | 部分: 稀疏基矩刻画 iff (DensenessCriteria); 一阶矩/临界指数定理的 Hilbert 空间与稠密性收尾未形式化 |
| SL_stability_moment_jump.tex | 一般递推增长下界与充分性; 实际解对角判据; B=0 模型分类; 有条件扰动与非零正交元反例 | 第三轮修订, 旧一般分类及无条件基扰动结论撤回 | 历史 StabilityGrowth 给出下界, Stability 的 sharpB 明确为 0; 新 AuditRound3 仅覆盖所列局部代数与递推目标. 完整 Hilbert 空间证明、无穷级数分类与扰动反例全链未全部形式化 |
| SL_third_order_recurrence_theory.tex | 三阶递推一般理论: 积分解分类/精确降阶/最小解 | 已证 | 部分: 一般框架 + Lemma 1 固定点等价 + Theorem 3 前向降阶 (ThirdOrder); Theorem 2 闭式 + 固定点轨迹充分方向 + 比值恒等式 (ThirdOrderClosedForms); 分类方向 (Theorem 1 反向, ThirdOrderClassification); 变差常数/第三解代数核心 + 定理 3 反向 (ThirdOrderMinimal); 剩余: 三解 Casoratian 非零 (源数值) 与最小解唯一性/渐近 (源数值/符号计算) 未形式化 |
| SL_krein_c0_limit.tex | 移位 Krein 算子 c->0 退化极限的结构稳定性 | 已证 | 部分: 多项式级 radical (c=0 配对 radical = span{1,x}) + 低模范数闭式 (K_0..K_4) + ||K_4||^2 -> atTop + span 分解 (KreinDegenerateLimit) + n>=4 一般 Θ 增长与 ||K_n||^2 -> +infinity (KreinHighGrowth); 商空间级 (H^1/W ≅ L^2_0, quotient/unit, complete (b)-(d)) 未形式化 |
| SL_ratio_proof.tex | sup_{n,rho} lambda_{n+1}/lambda_n = nu(R) (平衡相位 + MW 引理 2) | 已证 | 部分: BalancedPhase (三角闭式核心) + TransferMatrix (三段转移矩阵乘积/secular 方程/平凡不等式); 转移矩阵到特征值的谱论连接与 MW 引理重证仍未形式化 |
| SL_inf_ratio_proof.tex | inf_{n,rho} lambda_{n+1}/lambda_n = 1 (常密度高频序列已足够) | 已证 | 未开始; 无需为这个全序列结论先形式化一般 Weyl 渐近 |
| SL_mw_lemma_reproof.tex | Mahar-Willner 引理 1-2 独立重证 (周期延拓 + 零点截断) | 已证 | 未开始 |
| SL_fixed_n_supremum.tex | 固定 n 上确界: 交替配置平衡相位结构, n=1,2 闭式 | 部分 (全局极值未证) | 部分: ReflectionSymmetry限固定ω; AuditRound9证明归一化/物理F的代数桥接. 第九轮已有全部n的解析2n根计数及候选单调极限证明, 这些谱论结论尚未形式化 |
| SL_gap_extremals.tex | 相邻间距极端值 (SUP/INF 配置表) | 数值强猜想 (n>=2 未严格) | 未开始 (源未严格证明, 不宣称形式化) |
| SL_gap_n1_proof.tex | n=1 间距极端值定理 | 已证 | 未开始 |
| SL_gap_n1_symline_proof.tex | 缺口 (a): 阱族对称线唯一零点 + D 单峰 | 已证 | 部分: P1/P2 对数导数界与 W0 引理的证书自由代数核心 (SymlineKeyLemma: q0/Gamma0 定位, W0 γ<4q0/3, P1_bound, P2_bound, P1_lt_P2, Fep_lt_zero_of_nonneg, gamma0_mono) + 唯一零点与符号结论装配核心 (SymlineUniqueZero, 分析钩子: 端点符号/相位分支/导数恒等式); 剩余: Fe 端点评值 (lem:endpoints) 与相位分支约化 γ=π-α2(c)<=γ_0(q) 的证明收尾 |
| SL_gap_n1_symline_allR_proof.tex | 对称线张力比: P1/P2 比较引理 + FeEquiv/ρ 等价 + 张力比链 (代数核心) | 已证 | 完整 (代数核心 + 超越事实): SymlineTensionRatio (P1/P1_tan/FeEquiv_eq/FeEquiv_iff_rho_lt_one/P2/tension_ratio_chain 与辅助 T_pos/Delta_pos/Q0/rho0, 含 gamma_0* IVT 存在性/位置与 Lemma ys2 严格界证书自由形式化); 剩余: n=1 定理族其余文档与 n>=2 开关/约化 |
| SL_gap_n1_well_rigidity_allR_proof.tex / _R32.tex | 缺口 (b): 阱族全 R (及 1<R<=3/2) 相位刚性 | 已证 | 未开始 |
| SL_gap_n1_O3a_phase_rigidity_proof.tex | O3a: 势垒族 sign-consistent good root 唯一性 | 已证 | 未开始 |
| SL_gap_n1_inf_limit_proof.tex | R->inf 极限定理 A | 已证 | 未开始 |
| SL_gap_nge2_exact_2n_switches_proof.tex | 相邻谱隙极值子精确 2n 开关定理 | 已证 | 未开始 |
| SL_gap_nge2_finite_reduction_proof.tex | n>=2 有限块约化 | 已证 | 未开始 |
| SL_spectral_topics_summary.tex 等 3 份 summary | 综述/研究总结 | 汇总 | 不适用 |
## Scaffolds (partial results, NOT formally verified)

- `SL/DensBC_O1_Scaffold.lean` -- DensBC O1 Theorems 2-5 + O1' open core placeholders (`sorry`, `-- SCAFFOLD`).
- `SL/LeftDefDensity_Scaffold.lean` -- left-definite density L1'/L1''/L2/L3/L4/L5 + O1'LD open core placeholders (`sorry`, `-- SCAFFOLD`).
- `SL/MinDirectionAudit_Scaffold.lean` -- min-direction audit accepted-claims placeholder (`sorry`, `-- SCAFFOLD`).
- `SL/HsOperatorDomain_Scaffold.lean` -- hs-operator-domain (s>=4): Theorem MO (Q_n^{(s)} in D(K_c^{s/2}) iff n in {0,1}), Lemma DE/DO/DM/A-POS/L-KS (Krein transport deficit positivity), Theorem SPD (operator domain != abstract completion), Theorem ND (span not dense), Q1a degree-spectrum open. Placeholders (`sorry`, `-- SCAFFOLD`). `lake build SL.HsOperatorDomain_Scaffold` = 8567 jobs, exit 0.
- See `formalization_progress.md` for the scaffold register.

## 3. 诚实说明

- 上表"源状态"以项目文档与 AGENTS.md 会话记录为准; 若某文档在源中即标注数值/开放,
  此处不宣称形式化 (形式化不能把未证内容变成定理).
- "已形式化"只表示 Lean 内核接受证明, 不代表源文档中引用的文献定理 (如 MW 引理 2,
  Weyl 渐近) 本身已被形式化; 完整定理形式化需把这些外部依赖一并处理.
- 会话 66 审计发现 F-001 (源文档非形式化缺陷): SL_stability_moment_jump.tex 定理 2.1
  陈述的假设 A_m>=B_m 弱于其证明实际使用的 A_m-B_m>=c_0; 形式化采用证明所需假设.
  2026-08-11 (会话 67) 已更正: 源文档定理 2.1/2.2 假设统一改为 B_m>=0 且
  A_m-B_m>=c_0, 与形式化一致 (F-001 RESOLVED).
- MomentRecurrence 在 Q 上形式化 (匹配 KcPolynomial 的精确有理系数); R 情形为同一
  代数的换基, 未单独形式化 (见 audit_report.md 独立性说明).
- 之前会话 31 在另一个历史工程中有独立的增长引理/平衡相位形式化;
  仓库内 lean-proof 为当前规范副本.

## 4. 路线图 (按优先级)

1. [已完成, 会话 66] 把 MomentGrowth 推广到一般系数 (SL_stability_moment_jump.tex 的
   定量增长引理: B_m>=0 且 A_m-B_m>=c_0 时 u_m >= prod (A_k-B_k)/c_0) ->
   SL/StabilityGrowth.lean, 泛化到任意线性有序域, 覆盖偶/奇两组系数 (A'_m,B'_m 同为
   一般系数情形).
2. [已完成, 会话 66] H^2 矩递推: 由 KcPolynomial 的恒等式导出矩递推
   c mu_{2j} = A_j mu_{2j-2} - B_j mu_{2j-4} 及缩放引理 (自由参数 mu_2/mu_3) ->
   SL/MomentRecurrence.lean (Q 上, 线性泛函抽象).
3. [已完成: 会话 69] H^2 完备性形式化全链: StabilityGrowth + MomentRecurrence +
   MomentBound + Completeness (湮灭 + Weierstrass 收尾), 9 文件机器验证通过;
   剩余缺口: 等距同构 K_c: H^2 -> L^2 与 L2 稠密扩展 (O16), 稳定性门槛定理 Thm 2.2/2.3.
4. [完成核心: 会话 77] SL_stability_moment_jump.tex 稳定性定理 (sum min(eps_k,1) = omega(log m) => 超多项式)
   与尖锐性定理的形式化: Stability.lean 覆盖 Thm 2.2 泛函核心
   (superpolynomial_of_divergent_sum/logsum, annihilate_of_superpolynomial/divergent_sum,
   stability_moments_zero) 与 Thm 2.3 尖锐性级数 (sharp_product_eq/sharp_recurrence/
   sharp_poly_bound/sharp_term_bound/sharp_series_summable); 11 文件 lake build 绿,
   sorry/axiom 0. 剩余: 完备性收尾 w=0 (稠密性, O16 类缺口) 与 §4 后门槛分类未形式化.
   源文档假设更正见 F-001 (2026-08-11 会话 67 RESOLVED).
5. [部分完成: 会话 91] MW 引理 1-2 与比值上确界定理的代数核心已补全: BalancedPhase (平衡相位三角闭式) + TransferMatrix (三段转移矩阵乘积、sup/inf secular 方程、Dirichlet 条件与平衡相位根、平凡不等式); 剩余: 转移矩阵条件到特征值的谱论等价、MW 周期延拓/零点截断的谱论重证.
6. 间距线 (n=1 定理族, n>=2 开关/约化) 体量大且分析密集, 建议拆义务逐条形式化.
7. [已完成: 会话 70] H^s 显式正交系统线第一步: TransferOperator (K_c^{-r} x^k 闭式 + K_c 双射 + 迭代闭式, 9 文件机器验证通过). 第二步 (会话 85): HsOrthogonalSystems 传输约化 (见第 10 条). 剩余: 算符级等距 K_c^r: H^s -> L^2/H^1 与 H^s 完备性 (谱论/稠密性).
8. [部分: 会话 78+84] H^3 线: H3Completeness.lean (矩跳变/缩放/增长/湮灭代数核心) + H3MomentBound.lean (解析 H1 矩上界, Cauchy-Schwarz + sqrt 初等估计, 已接入 hbdE/hbdO 闭合 h1_moments_zero_of_orthogonal) + H1Isometry.lean (FTC 胶水 ftc_delta, H1 内积识别 h1Inner_eq_h1MomentFunctional, 正交传输 h1Inner_moments_zero_of_orthogonal / h1Inner_eq_zero_of_orthogonal, 正定核心 h1NormSq_nonneg / h1NormSq_eq_zero_imp_ae_zero), 17 文件 lake build 绿 (8575 jobs), sorry/axiom 0. 剩余: 算符级等距同构 K_c: H^3->H^1 (双射/谱, 需谱论) 与多项式稠密性 (p->w 步骤).
9. [已完成: 会话 79-81] 三阶递推线: ThirdOrder.lean (一般框架 IsSolution/ratioMap, Lemma 1 fixed_point_iff, Theorem 3 前向 reduction) + ThirdOrderClosedForms.lean (Theorem 2 偶/奇闭式逐项验证, 固定点轨迹乘法与 ratioMap 形式, 比值恒等式 1/(2n+7) 与 3/(2n+9)) + ThirdOrderClassification.lean (Theorem 1 反向分类: j=3,4,5 通分消分母 + 因子提取, 偶族 beta in {1,-1} / 奇族 beta in {3,1}), 15 文件 lake build 绿 (8573 jobs), sorry/axiom 0. 会话 86: ThirdOrderMinimal.lean (定理 5 变差常数和式 + 定理 3 反向: variation_constant_solution/casoratian 族/lin_indep_sInd/withInitial/reduction_converse/zInd_solution, 19 文件 8576 jobs 绿). 剩余: 三解 Casoratian 非零 (源数值) 与最小解唯一性/渐近 (源数值/符号计算) 未形式化.
10. [已完成: 会话 85] H^s 显式正交系统线第二步: HsOrthogonalSystems.lean (传输约化): Legendre 闭式与 deg P_n = n (natDegree_legendreClosed), aSeq 递推 (源 (9), 基值 a_0..a_3=1, a_4=1+15/c), 传输机制 (KcR_iter_inv_iter 经 Function.LeftInverse.iterate, deg 保持族), 配对/约化定理 (hs_even_pairing/hs_odd_pairing: 正交性归约为经典系) 与组装 (hs_even_main/hs_odd_main); Legendre/Krein-Sobolev 经典正交性以假设接入 (文献事实, 未形式化); 算符级等距与完备性未形式化. 17 文件 lake build 绿 (8575 jobs), sorry/axiom 0.
11. 三阶最小解唯一性的代数核心 (变差常数/第三解) 已由 ThirdOrderMinimal 形式化 (会话 86); 剩余: 三解 Casoratian 非零与最小解渐近 (源数值) 未形式化; 下一块: Krein c->0 极限; MW 重证与间距线体量大, 建议拆义务逐条形式化.
12. [完成多项式级 + 一般增长: 会话 87/88] Krein c->0 退化极限: KreinDegenerateLimit.lean (radical_pair0 / kS_norm_zero..four / tendsto_norm_four_atTop / poly_mem_span_quotient) + KreinHighGrowth.lean (aSeq 上下界 Theta 界与 tendsto_norm_atTop, n>=4), 20 文件 (21 扫描) lake build 绿, sorry/axiom 0. 剩余: 商空间级定理 (H^1/W ≅ L^2_0, 单位归一化解收敛, complete (b)-(d)) 需泛函分析 (稠密性/谱论), 建议专门会话.
13. [完成反射对称矩阵核心: 会话 92] 固定 n 交替配置的 J-共轭反射对称: ReflectionSymmetry.lean (J_Tcell/J_Tend/J_conj_pow/M_reflection/F_reflection), 22 文件 (23 扫描) lake build 绿, sorry/axiom 0. 剩余: 源中 y=ω√R·t 相位归一化与矩阵条件到特征值的谱论等价, 以及 2n-根计数/平衡定理 (源数值) 未形式化.
14. [完成稠密性准则矩刻画核心: 会话 93] SL_denseness_criteria.tex 定理 2 的稀疏基矩刻画 iff: DensenessCriteria.lean (sparse_even/odd_apply, even/odd_moments_of_orthogonal, even/odd_orthogonal_of_moments, sparse_moment_characterization), 23 文件 (24 扫描) lake build 绿, sorry/axiom 0. 剩余: 一阶矩准则/临界指数定理的 Hilbert 空间嵌入、稠密性与 Weierstrass 收尾未形式化.
15. [完成代数核心: 会话 95] 间距线 n=1 对称线代数核心: SymlineTensionRatio.lean (P1/P1_tan 比较引理, FeEquiv_eq 公分母形式, FeEquiv_iff_rho_lt_one 等价), 24 文件 (25 扫描) lake build 绿 (8582 jobs), sorry/axiom 0. 剩余: 超越事实 (γ_0* 位置, (y sin γ)^2>=π^2/4, P2 三正项分解) 与完整张力比链条; n=1 定理族其余文档与 n>=2 开关/约化.
16. [完成 P2 + 张力比链: 会话 96; 超越事实: 会话 100] 同一文件补全 P2 (三正项非负分解, 对一切实数 q 成立, 比源更强) 与 tension_ratio_chain (rho<=rho0, P1+P2 乘积), 25 文件扫描 lake build 绿 (8582 jobs), sorry/axiom 0. 会话 100 形式化 gamma_0* 存在性/位置 (IVT: tan γ=2(π-γ)/3 在 (π/4, 9π/20) 有根; 端点证书 φ(π/4)=1-π/2<0 由 π>3, φ(9π/20)>0 由 tan x>x + 线性比较) 与 Lemma ys2 严格形式 (f(γ)=(π-γ)sinγ 在 [π/4,π/2] 严格凹 + 弦界 f(π/4)=3π√2/8>π/2, f(π/2)=π/2; 只用 γ_0*>π/4, 不依赖源的有理位置证书), Delta_pos/Q0_nonneg/P2/tension_ratio_chain 假设改为 GammaStar<=γ. 剩余: n=1 定理族其余文档与 n>=2 开关/约化.
17. [完成 P1/P2/W0 代数核心: 会话 101] 间距线 n=1 对称线 KEY LEMMA 核心: SymlineKeyLemma.lean
    (q0/Gamma0 证书自由定位: 4/5<q0<5/6, Gamma0<π/2-4/9, cot Gamma0>1/2; W0 引理
    0<γ<=Gamma0 时 W0 γ<4q0/3; P1_bound G<=-(6√6-6)/5; P2_bound -4/3<G(π-γ) 以
    γ<=Gamma0 为假设; P1_neg/P1_lt_P2/Fep_lt_zero_of_nonneg/gamma0_mono),
    26 文件扫描 lake build 绿 (8583 jobs), sorry/axiom 0. 相位分支约化
    (γ=π-α2(c)<=γ_0(q)) 为文档钩子未形式化; 剩余: Fe 端点评值与唯一零点收尾,
    n=1 定理族其余文档与 n>=2 开关/约化.
18. [完成 KEY LEMMA 装配核心: 会话 102] 间距线 n=1 对称线唯一零点: SymlineUniqueZero.lean
    (Mf_pos/FeHalf_neg/FeZero_limit_pos 代数核心, positive/negative_of_no_zero_and_pos
    符号恒定, existsUnique_zero_signs_of_nonneg_mono 通用装配: 右极限正 + IVT 存在性,
    极大点/左右斜率极限 + ge_of_tendsto 唯一性, 符号结论; Fe_deriv_neg_of_nonneg 与
    keylemma_concrete 具体化), 26 文件 (27 扫描) lake build 绿 (8586 jobs), sorry/axiom 0.
    分析钩子 (端点符号 lem:endpoints, 导数恒等式 eq:Fep, 相位分支 γ=π-α2(c)<=γ_0(q))
    在文件头与 audit_report §18 显式声明; 剩余: 钩子证明收尾, n=1 定理族其余文档与
    n>=2 开关/约化.

## Scaffold register
- `SL/DensBCO1p2Hlambda.lean` | RIGOROUS_PARTIAL_RESULT | runs/rigorous-open-math-research/R-20260816T220000Z-densbc-o1p2/candidate_proof.md | open: O1': general/weighted-L2 realizability (open)

- `SL/DensBCO1pDecision.lean` | RIGOROUS_PARTIAL_RESULT | runs/rigorous-open-math-research/R-20260816T210000Z-densbc-o1p/candidate_proof.md | open: O1': general H realizability step (open)
- `SL/A6Root1RationalNoGo_Scaffold.lean` | RIGOROUS_PARTIAL_RESULT | runs/plugin-perf-eval/R-20260822T000000Z-a6-reuse/candidate_proof.md + runs/plugin-perf-eval/R-20260822T000000Z-a6-audit/audit_report.md | open: root-0/minimal branch rational exclusion remains open
- `SL/B3FixedN_Scaffold.lean` | RIGOROUS_PARTIAL_RESULT | runs/plugin-perf-eval2/R-20260822T220000Z-b3-baseline/candidate_proof.md + runs/plugin-perf-eval2/R-20260822T230000Z-b3-audit/audit_report.md | open: O1 equal-width optimum, O2 alternating-family monotonicity
- `SL/DensBCO1p3BandShift.lean` | RIGOROUS_PARTIAL_RESULT | runs/plugin-perf-eval3/R-20260823T000000Z-o1p-baseline/candidate_proof.md | open: formalize stable banded-shift Toeplitz density criterion (general O1' open)
- `SL/DensBCO1p3WeightedShift_Scaffold.lean` | RIGOROUS_PARTIAL_RESULT | runs/plugin-perf-eval3/R-20260823T000000Z-o1p-lightreuse/candidate_proof.md + runs/plugin-perf-eval3/R-20260823T010000Z-o1p-audit/audit_report.md | open: general O1' (H_{beta,lambda} only)
- `SL/O1pLD_L2_Scaffold.lean` | RIGOROUS_PARTIAL_RESULT (STRICT subset + NOT-YET-STRICT labels) | runs/rigorous-open-math-research/R-20260823T030000Z-leftdef-o1pld/candidate_proof.md + re-audit R-20260823T050000Z-leftdef-o1pld-reaudit | open: general O1'LD, tail L^2 rigidity, H^1 finite-run realizability
- `SL/B3GeneralAlternatingChebyshev_Scaffold.lean` | RIGOROUS_PARTIAL_RESULT | runs/plugin-perf-eval4/R-20260823T060000Z-b3-current/candidate_proof.md + reaudit R-20260823T080000Z-b3-current-reaudit | open: O1 equal-width optimum, O2 alternating-family monotonicity
- `SL/KpOddFirstZero_Scaffold.lean` | RIGOROUS_PARTIAL_RESULT | runs/plugin-benchmark-20260830-v19-live-recovery-g1p/workspace/runs/rigorous-open-math-research/R-20260830T020000Z-g1p-live-recovery/candidate_proof.md + independent_audit.md | open: KP-DET corank-one Jacobi kernel, simultaneous sector singularity, KO-DET
