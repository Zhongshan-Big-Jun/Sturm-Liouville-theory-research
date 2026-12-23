<!-- math-research:survey-v1 -->

# 左定空间中的多项式逼近与弦的相邻谱极值

[项目首页](../README.md) · [问题地图](../problems/README.md) · [研究地图](../research_map.md) · [记号](#记号) · [参考文献](#参考文献)

删去无穷多个多项式以后, 其余各项还能逼近哪些函数? 对一根两端固定的弦, 怎样分配有上下界的密度, 才能使相邻两个特征值的比值或间距达到最大?

这两个问题都要从边界条件出发. 在逼近问题中, 端点条件决定哪些多项式可以使用. 在弦的问题中, 两个相邻模态的零点决定密度应当在哪里切换. 本文所说的谱隙是**特征值之差**, 即角频率平方之差.

**主要结论.** 在原多项式族全体可用的阶数范围内, [任意删项后的余维](SL_full_window_deletions_and_finite_constraints.md)由两个级数与至多三个中心迹决定. 对弦而言, [第一谱隙的两个极值](../results/revisions/First.md)都只由一种密度取得. 更高阶的极值密度恰有[两倍于指标的跳点](SL_gap_nge2_exact_2n_switches_proof.tex), 但跳点个数还不能决定它们的位置.

**[现行问题地图: A13–A15 与原有编号](../problems/map.md).** 三个定量问题见下文第 3A 节. 先前 42 稿采用的版本见[手稿导读](manuscript-guide.md), 已形式化的范围见[核验清单](../formal/README.md). 页首的旧问题表和研究图按各自日期读取.

## 1. 多项式可以用到几阶

固定 $c>0$. 在 $L^2(-1,1)$ 中取算子 [$K_c$](#notation-operator), 令

$$
\begin{aligned}
K_cf&=-f''+cf,\\
D(K_c)&=\left\{f\in H^2(-1,1):
f'(\pm1)=\frac{f(1)-f(-1)}2\right\}.
\end{aligned}
$$

对 $s\ge0$, 用 [$\mathcal H_c^s$](#notation-space) 表示 $D(K_c^{s/2})$, 范数为 $\|K_c^{s/2}f\|_2$. 这采用了 [Fischbacher 等人的左定空间约定](#source-scale). 具体的边界条件仍须逐阶检验.

**定义 1.** 从 $1,x$ 开始, 对每个 $m\ge2$ 和 $\delta\in\{0,1\}$ 定义[原多项式族](#notation-family)

$$
p_0=1,\qquad p_1=x,\qquad
p_{2m+\delta}=x^{2m+\delta}
-\frac{m}{m-1}x^{2m-2+\delta}.
$$

为什么要减去第二项? 偶函数须满足 $f'(1)=0$, 奇函数须满足 $f'(1)=f(1)$. 代入这两个等式, 得到同一个系数 $m/(m-1)$. [奇偶分解](../literature/absorption-20260923/domains/proofs/01-parity-unitary.md)还把区间缩至 $(0,1)$, 在 $0$ 处分别取 Neumann 与 Dirichlet 条件.

**定理 1. [原族的稠密性](SL_fractional_left_definite.tex#L462).** 全部 $p_j$ 属于 $\mathcal H_c^s$ 且张成稠密子空间, 当且仅当 $0\le s<7/2$. 从 $s=7/2$ 起, 除 $1,x$ 外, 各项都不再属于该空间.

以 $p_4=x^4-2x^2$ 为例. 它满足原边界条件, 但 $p_4'''(1)=24$. 对偶支的余弦系数分部积分, 第一层边界项消失, 第二层留下非零的 $k^{-4}$ 首项. 相应特征值为 $(k\pi)^2+c$, 幂域范数平方的尾部因而与

$$
\sum_{k\ge1} k^{2s-8}
$$

同敛散. 这说明了临界阶的来源. 要证明稠密, 还需在幂域范数中逼近任意函数. [完整论证](SL_fractional_left_definite.tex)先将 $f$ 谱截断为 $f_M=\mathbf{1}_{[c,M]}(K_c)f$, 再用满足两层边界条件的多项式 $q$ 在 $\mathcal H_c^4$ 中逼近 $f_M$. 因为 $K_c\ge cI$, 有

$
\|f-q\|_{s,c}\le \|f-f_M\|_{s,c}
+c^{(s-4)/2}\|f_M-q\|_{4,c}.
$

两项可以依次任意减小, 而每个这样的 $q$ 都是原族的有限线性组合. 在较高阶中, 个别项失去资格也不排除其代数组合重新满足条件. 例如 $p_6-\tfrac72 p_4=x^6-5x^4+7x^2$ 属于 $\mathcal H_c^4$.

## 2. 删项与中心迹

以下设 $0\le s<7/2$. 令 $N\subset\{0,1,4,5,\ldots\}$ 为保留的指标, [$V_N$](#notation-closure) 为相应多项式在 $\mathcal H_c^s$ 中的闭复线性包. 把高次项分成两支:

$$
S_\delta=\{m\ge2:2m+\delta\in N\},\qquad
H_\delta=\sum_{m\in S_\delta}\frac1m,\qquad \delta=0,1.
$$

**定理 2. [任意删项的闭包与余维](SL_full_window_deletions_and_finite_constraints.md).** 若 $H_0=H_1=\infty$, 则 $V_N$ 恰由下表中生效的条件刻画, 每一个条件贡献一维余维. 若至少一个级数收敛, 则 $V_N$ 的余维无穷.

| 被删的项 | 生效的阶数 | 余下各项共同满足的条件 |
| --- | --- | --- |
| $p_0$ | $s>1/2$ | $f(0)=0$ |
| $p_1$ | $s>3/2$ | $f'(0)=0$ |
| $p_4$ | $s>5/2$ | $f''(0)=0$ |

严格不等号不能换成等号. 例如删掉 $p_4$ 而保留其余各项. 因为 $p_4''(0)=-4$, 在三阶空间中丢失了一个独立的[中心迹](#notation-traces). 在 $s=5/2$ 时, 二阶导数的点值还不是连续泛函, 删去这一项仍稠密.

**证明: 发散情形.** 设连续复线性泛函 $\ell$ 在保留族上为零. 把偶支的指标改成复参数, 在 $\Re z>0$ 定义

$$
P_z(x)=|x|^{z+6}-\frac{z+6}{z+4}|x|^{z+4}.
$$

$P_z$ 和 $xP_z$ 满足相应边界条件. 在目标空间中它们关于 $z$ 全纯, 范数为 $O((1+|z|)^4)$. 因此 $\ell(P_z)/(1+z)^4$ 是右半平面上的有界解析函数. 对保留的 $m\ge4$, 它在 $z=2m-6$ 处为零. 若 $H_0=\infty$, 这些零点违反非零有界解析函数的 Blaschke 条件, 故该函数恒为零. 奇支同理. 令 $z$ 趋于零补入 $m=3$, 遂知 $\ell$ 消去所有次数至少为 $6$ 的列. 由对偶性, 只需应用[有限删项的闭包公式](SL_cofinite_all_orders.tex#L89).

**证明: 收敛情形.** 把收敛支的每一列拆成两个单项式并去重, 所得指数集 $E$ 仍满足 $\sum_{\alpha\in E}(\alpha+1)^{-1}<\infty$. 对有限子集 $J\subset E$ 和 $q=1/2$, Gram 行列式给出

$$
\operatorname{dist}_{L^2(0,1)}^2
\left(x^q,\operatorname{span}\{x^\alpha:\alpha\in J\}\right)
=\frac1{2q+1}\prod_{\alpha\in J}
\left(\frac{q-\alpha}{q+\alpha+1}\right)^2 .
$$

各因子均非零, 且它们与 $1$ 之差的绝对值之和有限. 故右侧有与 $J$ 无关的正下界, 额外添入有限个整数指数也不改变这一点. 若余维有限, 则由普通多项式的稠密性, 有限个单项式就能补满商空间, 矛盾. 将这些正交障碍按相应奇偶性延拓, 再限制到在 $L^2$ 中稠密的幂域, 仍得到无穷多个独立的连续泛函.

例如在二阶空间中保留 $1,x$, 两支都取 $m=2j$ 时仍稠密, 都取 $m=2^j$ 时则余维无穷, 这里 $j\ge1$. [这两种删法](../literature/absorption-20260923/approximation/notes/04_infinite_deletions.md)的区别在于保留指标的倒数和, 而非删去项的个数.

[尚待刻画的是收敛侧的闭包本身](../problems/README.md). [Fricain 与 Lefèvre](#source-muntz)把纯幂的 $L^2$ 闭包对应到 Hardy 空间中的模型空间. 上面的拆项扩大了原线性包, 丢掉了同一列中两个系数之间的比例, 因而不能直接从纯幂闭包读出原问题的答案. 一种思路是[保留配对系数, 直接描述零化泛函](../problems/routes/deletions.md); 也可从[有限次投影的误差](../problems/routes/deletions.md)研究闭包.

## 3. 筛选与投影有何不同

设 $0\le s<7/2$, $V$ 是 $\mathcal H_c^s$ 中有限个连续线性泛函的核交. 只留下本来就属于 $V$ 的 $p_j$, 与先把每个 $p_j$ 正交投影到 $V$ 中, 是两种不同的逼近方法.

**定理 3. [逐项筛选的充要条件](SL_full_window_deletions_and_finite_constraints.md).** 在 $0\le s<7/2$ 内, 留下的多项式在 $V$ 中稠密, 当且仅当 $V$ 是上一节所列连续中心迹中若干个的核交, 允许空交. 若放宽到一般闭子空间, 还要[分开比较筛选、重组和投影](../problems/routes/constraints.md).

**证明.** 事实上, 若筛选成功, 所得闭包有有限余维, 两支倒数和就必定都发散. 删项定理随即给出必要性. 反之, 每个生效的中心迹恰好剔除对应的一列, [余有限删项](SL_full_window_deletions_and_finite_constraints.md)即给出充分性.

若允许投影, 对任意列族 $E$ 和闭子空间 $V$, 正交投影 $P_V$ 满足

$$
\overline{\operatorname{span}}(P_V E)=V
\quad\Longleftrightarrow\quad V\cap E^\perp=\{0\}.
$$

这是因为对 $v\in V$ 有 $\langle v,P_Ve\rangle=\langle v,e\rangle$. [投影判据](SL_projection_moment_repairs.tex#L153)适用于任意闭子空间, 却没有回答[一般约束下如何从原族选列](../results/revisions/Left.md).

若还要求展开系数稳定, 可以换用[按次数分层的 Riesz 基](SL_integer_left_definite_riesz_systems.md). 对任意整数 $r\ge1$, 先用次数至多 $2r-1$ 的 Hermite 多项式匹配允许的端点数据. 余项及其前 $r-1$ 阶导数在两端全为零, 其 $r$ 阶导数对次数小于 $r$ 的多项式正交. 因此可从第 $r$ 次 Legendre 多项式起逐项积分 $r$ 次. 这一构造在所有整数阶都可用, 且对 $N\ge2r-1$ 有

$$
\dim(\Pi_N\cap\mathcal H_c^r)=N+1-2\lfloor r/2\rfloor,
$$

其中 $\Pi_N$ 是次数不超过 $N$ 的多项式空间. [这一替代基](SL_integer_left_definite_riesz_systems.md)的稳定性来自端点数据和导数的范数等价, 不能由原族的稠密性推出.

## 3A. 稠密之后: 精度、支撑与约束

在第二左定空间中, 只保留 $1,x,p_4,p_5,p_8,p_9,\ldots$ 仍然稠密. 即使保留项越来越多, 被删去的 $p_6$ 仍能用来检验有限初段的精度. 要比较两组有限维空间, 先固定目标的正则性和量误差的范数.

沿用 [$K_c$](#notation-operator) 与[原族](#notation-family). 以下 $c>0$ 固定, $\epsilon=0,1$ 标记奇偶支, $\delta>0$ 表示比第二层多出的光滑度. 以 [$\mathcal K_\delta$](#notation-highBall) 表示 $\mathcal H_c^{2+\delta}$ 的闭单位球, 全部误差在 $\mathcal H_c^2$ 中计算. 记 [$E_M$](#notation-fullSection) 为原族按次数排列的前 $M$ 项的线性包. 当 $M\ge2$ 时, 它是次数不超过 $M+1$ 的全部边界相容多项式. [共同引理](../results/krein-approximation/model.md)给出两个重要工具: 用谱展开算同维宽度, 在去掉仿射项后, 用保持原坐标支撑的奇偶变换算单项式距离.

### 隔项保留的代价

令 $U_N=\operatorname{span}\{1,x,p_{4j},p_{4j+1}:1\le j\le N\}$. [讲义 §20.6.5](#source-KreinA13Lecture)的[整球误差估计 A13](../results/krein-approximation/A13.md)为

$$
\begin{aligned}
 e_N(\delta)
 &=\sup_{f\in\mathcal K_\delta}\operatorname{dist}_{2,c}(f,U_N)\\
 &\asymp_{c,\delta}
 \begin{cases}
 N^{-\delta/2},&0<\delta<5/2,\\
 N^{-5/4}\sqrt{\log N},&\delta=5/2,\\
 N^{-5/4},&\delta>5/2 .
 \end{cases}
\end{aligned}
$$

若允许任选 $2N+2$ 维空间, 最优误差恰为 $(c+(N+1)^2\pi^2)^{-\delta/2}$. 两个误差都趋于零, 它们的比值却趋于无穷.

为什么临界点有对数? 令 $R_N$ 为到 $U_N$ 的正交投影的余项算子. 对频率不超过小常数乘 $\sqrt N$ 的偶模态, 可以把投影余项的主项都写成 $R_N(p_6/18)$ 的倍数. 在临界阶, 按高阶范数归一化后, 这些倍数的平方和是 $(\log N)/(8\pi)+O(1)$, 这里固定了低频截断常数. 再求第一缺项的精确距离, [未刊报告 §§2.3–2.4](#source-KreinA13Report)的[加强结论 A13-Limit](../results/krein-approximation/A13.md)给出

$$
 \lim_{N\to\infty}\frac{N^{5/4}e_N(5/2)}{\sqrt{\log N}}
   =\frac{\Gamma(3/4)}{4\pi\sqrt5}.
$$

当 $\delta>5/2$ 时, 平方和收敛, [同一证明](../results/krein-approximation/A13.md)给出了依赖 $c,\delta$ 的级数常数.

### 保持所有初段的换基

若不删项, 改取一组 Riesz 基 $v_j$, 使前 $M$ 项对每个 $M$ 都张成 $E_M$, 则各初段的最佳逼近误差不变. 此时问的是计算一个 $v_j$ 需要多少个原成员. 记这个数为 [$\kappa_j$](#notation-supportSize).

[讲义 §20.7](#source-KreinA14Lecture)的[A14](../results/krein-approximation/A14.md)给出 $\kappa_M\ge M/2-C\sqrt M$. 同时存在一组固定的基, 在无穷多个位置上有 $\kappa_M\le M/2-\gamma\sqrt M$, 其中 $\gamma>0$ 固定. 这项构造须使无限维换基算子有有界逆; 仅仅逐个初段可逆还不够.

这样的节省能否从某处起一直维持? [报告 §3.3](#source-KreinA14Report)的[A14-Window](../results/krein-approximation/A14.md)给出否定回答. 令 $D(M)=M^{1/3}(\log M)^{2/3}$. 常数 $C$ 只需依赖 $c$ 和基的两侧稳定界. 对每个充分大的 $M$, 存在

$$
 M-CD(M)\le j\le M,\qquad \kappa_j\ge M/2-CD(M).
$$

由于 $D(M)=o(\sqrt M)$ 且 $j/M\to1$, 这样的 $j$ 不可能同时节省 $\gamma\sqrt j$ 项. [证明](../results/krein-approximation/A14.md)从首项转向一个中间次数的系数泛函, 用整个初段估计它的范数.

### 目标与试探函数有相同的零点

固定 $0<\alpha<1$. 在 $[-1,0]$ 上放置 $k=\lfloor\alpha M\rfloor\ge2$ 个含两端的等距节点. 令 $V_M$ 由第二层中在全部节点为零的函数组成. 两边都加约束后, 误差为

$$
 b_M=\sup_{f\in\mathcal K_\delta\cap V_M}
      \operatorname{dist}_{2,c}(f,E_M\cap V_M).
$$

当 $\alpha=1/2$ 时, 试探空间还剩 $M-k$ 维, 但误差有正下界. [讲义 §19.4.5 及习题 19.5](#source-KreinA15Lecture)的[A15](../results/krein-approximation/A15.md)说明了原因: 只要 $\alpha>1/\pi$, 所有满足节点条件且次数不超过 $M+1$ 的多项式, 在右半区间某个固定点相对于一致范数都指数衰减. 因此可用右侧的一个紧支光滑函数检验误差.

[报告 §4.3](#source-KreinA15Report)的[A15-Threshold](../results/krein-approximation/A15.md)补全了另一侧: $b_M\to0$ 当且仅当 $0<\alpha\le1/\pi$. 取 $n=M-3$. 在临界点仍有 $k-1\le M/\pi-1<n/\pi$. 因此把指定零点写成余弦值时, 对应角的最小间距大于 $\pi/n$. [构造](../results/krein-approximation/A15.md)把这些角嵌入扰动的 Chebyshev 网格, 再用 $(1-x^2)^2$ 补两端的相容性. 先处理一个光滑目标, 再借紧性过渡到变动的整球截面. 这一步给出收敛性, 并未给出统一误差速度.

三组问题的区别在于: A13 换了试探空间, A14 保留试探空间而换坐标, A15 让试探空间和目标集同时变化. [逐项来源与复核](../reports/krein-approximation-20261223/README.md)把讲义与报告的结论分开列出.

## 4. 一根弦的高频谱

令 $0<a\le\rho(x)\le b<\infty$ 几乎处处成立, $\rho$ 可测. 对两端固定的弦

$$
-u''=\lambda\rho u,\qquad 0<x<L,\qquad u(0)=u(L)=0,
$$

记从小到大排列的[特征值](#notation-spectrum)为 $0<\lambda_1<\lambda_2<\cdots$. 记其[相邻比值与谱隙](#notation-pair):

$$
r_n=\frac{\lambda_{n+1}}{\lambda_n},\qquad
D_n=\lambda_{n+1}-\lambda_n.
$$

**定理 4. [固定密度的极限](../results/B2/README.md).** 对每一根这样的弦, $r_n\to1$. 因而同时改变密度与指标时, 比值的下确界是 $1$, 且不取到.

**证明.** 记[光学长度](#notation-optical) $T=\int_0^L\sqrt{\rho(x)}\,dx$. [Tilli 与 Zucco 的谱渐近公式](#source-weyl)取主系数为 $1$, 势为 $0$, 给出 $n/\sqrt{\lambda_n}\to T/\pi$. 于是

$$
r_n=\left(1+\frac1n\right)^2
\frac{\lambda_{n+1}/(n+1)^2}{\lambda_n/n^2}\longrightarrow1.
$$

严格大于 $1$ 来自单重性. 若只求联合下确界, 常密度的比值 $(1+1/n)^2$ 已足够.

**收敛速度会随跳点改变.** 对单位弦, 左半密度为 $1$, 右半为 $4$. 从 $u(0)=0,\ u'(0)=1$ 出发, 令 $t=\sqrt\lambda/2$. 分别解两段常系数方程, 在中点接合 $u,u'$, 得到

$$
u(1)=\frac{\sin t\,(3\cos^2 t-1)}{\sqrt\lambda}.
$$

置 $\alpha=\arccos(1/\sqrt3)$. 每个 $(k\pi,(k+1)\pi]$ 内依次有三个根 $k\pi+\alpha,(k+1)\pi-\alpha,(k+1)\pi$. 因而对 $k\ge1$,

$$
r_{3k}=\left(1+\frac{\alpha}{k\pi}\right)^2,\qquad
3k(r_{3k}-1)\longrightarrow\frac{6\alpha}{\pi}\ne2.
$$

[这根两层弦](../results/B2/steps.md)说明, 即使只允许一个跳点, 也不能把常密度的首项 $2/n$ 作为 $r_n-1$ 的普遍渐近式. 失效的是[统一的首项系数](../problems/routes/ratios.md), 不是相邻比值趋于一的结论.

## 5. 相邻比值的最大值

现固定 $L=1$, 令密度在[容许类](#notation-box) $\mathcal K_R=\{\rho:1\le\rho\le R\text{ a.e.}\}$ 中变化, $R>1$. 将密度乘以常数会使特征值按相反的比例变化, 所以 $r_n$ 只需考虑反差 $R$, 而 $D_n$ 还依赖密度的绝对尺度.

**定理 5. [联合上确界](../results/revisions/Ratios.md).** 设 $\kappa=\sqrt R$, $\theta=\arccos(\kappa/(\kappa+1))$. 则

$$
\sup_{\rho\in\mathcal K_R,\ n\ge1}r_n
=\max_{\rho\in\mathcal K_R}r_1
=\left(\frac{\pi-\theta}{\theta}\right)^2=:\nu(R).
$$

首对极大密度从左到右取 $1,R,1$, 三段宽度之比为 $\kappa:1:\kappa$. [Mahar 与 Willner](#source-mahar)考察了分段连续类中的首对极值. [可测密度的论证](../results/revisions/Ratios.md)先用弱星紧性和固定编号特征值的连续性取得极值, 再由变分确定其形状.

从首对到所有指标, 关键是倍指标比较 $\lambda_{2n}/\lambda_n\le\nu(R)$. 由 $n+1\le2n$ 即得上界, 取 $n=1$ 就能达到. 反过来, 把首对最优的密度压缩成 $n$ 个相同的胞元, 只能使 $\lambda_{2n}/\lambda_n$ 达到这个值. 原来第 $k$ 个模态在每个胞元内有 $k-1$ 个零点, 加上 $n-1$ 个接缝, 总数为 $kn-1$. [重复胞元](SL_mw_lemma_reproof.tex)对应的是第 $kn$ 个模态. 当 $n>1$ 时, 第 $2n$ 个模态不是第 $n+1$ 个模态.

**固定指标时的候选.** 对 $n\ge2$, 交替排列 $n+1$ 个轻块与 $n$ 个重块, 两端都是轻块. 令轻块宽 $\kappa t_n$, 重块宽 $t_n=1/((n+1)\kappa+n)$, 则每一块的光学长度相等. 比较这个配置与重复胞元可见, 后者合并了接缝两侧的轻块, 内部轻块的宽度是端部的两倍.

记平衡配置的相邻比值为 [$c_n(R)$](#notation-candidate). 以 $y=\sqrt{\lambda}\,\kappa t_n$ 为共同相位, [首个相位区间](../runs/plugin-benchmark-20260824-calibration/codex-qed-replication/arms/c-qed/candidate_proof.md) $(0,\pi)$ 恰含 $2n$ 个简单根. 借助嵌套的 Jacobi 矩阵, 可得[候选值严格递减](SL_fixed_n_supremum.tex#L235), 且

$$
c_n(R)\downarrow
\left(\frac{\pi-\varphi}{\varphi}\right)^2,
\qquad \varphi=\arccos\frac{\kappa-1}{\kappa+1}.
$$

这个极限大于 $1$, 与上一节并不冲突: 此处密度随 $n$ 改变. [平衡配置是否使比值最大](SL_fixed_n_supremum.tex)仍须在所有可测密度中比较. 可以先[比较交替密度的块宽](../problems/routes/ratios.md), 也可以[直接估计末端相角的增量](../problems/routes/ratios.md). 前一种方法要先证明这种限制不会丢掉最大值.

## 6. 单阱不能控制所有相邻比值

[Hedhly 的单阱上界](#source-well)若用于第三与第二特征值, 给出 $\lambda_3/\lambda_2\le9/4$. [下述光滑对称单阱](../results/B2/single-well.md)在任意小的正扰动下都违反这一断言.

在单位区间上令

$$
h(x)=\cos(2\pi x)-\tfrac18\cos(4\pi x),
\qquad \rho_\varepsilon(x)=1+\varepsilon h(x).
$$

当 $0<\varepsilon<4/9$ 时密度严格为正. 由于 $h'=-2\pi\sin(2\pi x)(1-\tfrac12\cos(2\pi x))$, 它在中点左侧严格递减, 右侧严格递增. 这里先在正密度类中计算; 若要放入给定的 $\mathcal K_R$, 只需将足够小的扰动除以它的最小值, 比值不变.

对简单特征值的方程求导, 与未扰动模态 $\sin(j\pi x)$ 相乘并分部积分. 由于 $h$ 的平均值为零,

$$
\left.\frac{d}{d\varepsilon}\log\lambda_j\right|_0
=-2\int_0^1 h(x)\sin^2(j\pi x)\,dx
=\int_0^1 h(x)\cos(2j\pi x)\,dx.
$$

取 $j=2,3$ 时结果分别是 $-1/16,0$. 因而 $\log r_2=\log(9/4)+\varepsilon/16+o(\varepsilon)$. 对充分小的正 $\varepsilon$ 有 $r_2>9/4$. 这个反例针对全指标断言, 不否定只比较前两个模态的命题. [被检验的原断言](../problems/routes/ratios.md)与平衡交替配置的最优性是两个不同的问题.

## 7. 谱隙极值与密度跳点

**定理 6. [第一谱隙的极值](../results/revisions/First.md).** 对每个 $R>1$, 在 $\mathcal K_R$ 中, $D_1$ 的唯一极大密度在中央区间取 $R$, 两侧取 $1$; 唯一极小密度在中央区间取 $1$, 两侧取 $R$. 两者均关于中点对称, 区间宽度分别由各自的驻点方程决定. 唯一性按几乎处处相等理解. 特别地,

$$
\min_{\mathcal K_R}D_1<\frac{3\pi^2}{R}
<3\pi^2<\max_{\mathcal K_R}D_1.
$$

因此仅比较两根常密度弦, 在两个方向上都会错过极值.

**极值的必要条件.** 对实特征函数取[质量归一化](#notation-modes) $\int_0^1\rho u_j^2=1$, 并取 $u_j'(0)>0$. 对任一 $\sigma\in\mathcal K_R$, 可沿 $\rho+t(\sigma-\rho)$ 作右变分. 定义[切换函数](#notation-switch)

$$
f_n=\lambda_nu_n^2-\lambda_{n+1}u_{n+1}^2.
$$

在极大元处, [单侧变分不等式](../results/revisions/First.md)是 $\int_0^1(\sigma-\rho)f_n\le0$. 在 $f_n>0$ 的部分把 $\sigma$ 取成 $R$, 在负的部分取成 $1$, 便知原密度在那里已经分别等于 $R$ 和 $1$. 极小元的选择相反.

**为什么恰有 $2n$ 次切换?** 在 $u_n$ 的每个结点区间中, 比值 $u_{n+1}/u_n$ 严格递减, 这是相邻模态 Wronskian 的符号所决定的. 切换点对应于这个比值穿过 $\pm\sqrt{\lambda_n/\lambda_{n+1}}$. 内部结点区间从正无穷走到负无穷, 两端的区间却还要控制端点斜率.

在常密度块内, 两个模态的能量差

$$
K=(u_n')^2-(u_{n+1}')^2+\rho f_n
$$

为常数. 在跳点处 $f_n=0$, 因而各块的常数相同. 积分并代入归一化条件得到 $K=-2D_n<0$. 两端都有 $|u_{n+1}'|>|u_n'|$, 端点的导数比在左端大于 $1$, 在右端小于 $-1$, 其中右端符号由两相邻模态的零点奇偶性决定. 因此每个结点区间恰有两次穿越. 这就是[高阶谱隙的精确跳点数](SL_gap_nge2_exact_2n_switches_proof.tex)所需的额外信息.

首隙只剩两个跳点, 还需[排除不对称的极小配置](../results/revisions/Rigid.md)并证明对称线上的唯一性. 对 $n\ge2$, 跳点计数将极值问题化为有限维问题, 并没有证明所有极值密度都对称.

## 8. 驻点能否继续延拓

固定 $n\ge2$, 写 $0=x_0<x_1<\cdots<x_{2n}<x_{2n+1}=1$. 在相邻区间交替取 $1,R$, 允许从任一值开始. 设 [$F_i(R,x)$](#notation-residual) 为 $f_n(x_i)/\lambda_{n+1}$. 极值密度必须满足 $F(R,x)=0$.

**定理 7. [有限反差下的分离性](SL_G2_compactness_proof.md).** 对任意有限的 $R_*>1$, 存在 $\eta(n,R_*)>0$, 使得在 $1\le R\le R_*$ 上, 每一个精确内点解都满足

$$
\min_{0\le i\le 2n}(x_{i+1}-x_i)\ge\eta(n,R_*).
$$

这排除了分支在有限反差内因某一段长度趋零而终止的情形. 若要使用隐函数定理, 还须证明[关于跳点的雅可比矩阵可逆](../results/revisions/Multi.md). 一列残差很小的近似配置, 本身既不能保证存在精确解, 也不能排除分支相交. 检验非退化性时, 可从[二阶变分](../problems/routes/gaps.md)或[反射分块](../problems/routes/gaps.md)入手. 后者还须处理不对称根.

求导时尤其要区分两种扰动. 在固定空间 $H_0^1(0,1)$ 上, 记 $b_x(h,g)=\int_0^1\rho_xhg$. 若第 $i$ 个跳点的右值减左值为 $s_i$, 则移动这个跳点等于增减一小段积分, 故有[质量型导数](../results/revisions/Multi.md)

$$
\partial_{x_i}b_x(h,g)=-s_i h(x_i)g(x_i).
$$

这是点值作用. [有界密度扰动的谱尾估计](SL_bounded_direction_spectral_tail.md)要求扰动方向属于 $L^\infty$, 不能直接用于此式. [界面变分](../results/revisions/Multi.md)还要区分残差的导数和谱隙的 Hessian.

若只问大反差下的极限, 则对固定的 $n$ 已知[谱隙上确界](SL_gap_nge2_symmetry_local_proof.tex#L592)趋于 $(n+1)^2\pi^2$. 这一极限同样不能确定给定反差下跳点的位置. 要研究[高阶极值密度的唯一性](../problems/routes/gaps.md), 可以[跟踪全部精确驻点](../problems/routes/gaps.md), 或只比较极值, [先排除不对称配置](../problems/routes/gaps.md).

## 9. 如何排除一个表列最小值

**命题 8. [第十二谱隙的严格比较](../results/revisions/Gap12.md).** 当 $R=4$ 时, 存在一条关于中点对称、只取 $1,4$ 的弦, 满足

$$
D_{12}<0.255933600<0.25593826.
$$

因此旧表所列的 $0.25593826$ 不是最小值. 要否定一个最小值, 只需给出一条更好的弦, 无需求出全部驻点. [旧表主张](../problems/routes/gap12.md)的障碍在于[全体密度的下界](../problems/routes/gap12.md). 若要[确定真正的最小值](../problems/routes/gap12.md), 还须[比较所有可能的跳点配置](../problems/routes/gap12.md).

**证明.** 取[跳点表](../results/revisions/Gap12.md)中的十二个有理数为左半弦的跳点, 从密度 $4$ 开始交替, 右半由镜像得到. 从 $(u(0),u'(0))=(0,1)$ 积分到中点. 若中点函数值为零, 作奇延拓; 若中点导数为零, 作偶延拓. 两种延拓都满足右端条件.

| 中点所需条件 | 夹住根的两个谱参数 | 延拓后内零点数 |
| --- | --- | --- |
| $u(1/2)=0$ | $802.273868471$, $802.273868472$ | $11$ |
| $u'(1/2)=0$ | $802.529802070$, $802.529802071$ | $12$ |

每行用三次区间计算: 左右端点各一次, 验证相应中点量变号; 再把整个区间代入一次, 确定夹在其中的根处各跳点的符号. 每段相位长度小于 $\pi$, 非零解在一段内不可能有两个零点. 第一行在左半开区间有五个零点, 镜像后另加中点, 共十一个; 第二行有六个, 镜像后共十二个. 由[振荡定理的编号约定](#source-weyl), 两个根恰为 $\lambda_{12}$ 和 $\lambda_{13}$. 用第二行右端减第一行左端即得严格上界.

这里 [Lean 核验的六次计算](../results/revisions/Gap12.md)给出整数区间递推的符号和有理数比较. 从这些整数到实解的包围, 还须估计 Taylor 余项并用连续性得到根; 从根到谱隙, 还须完成上述零点计数. 这两步见[解析证明](../results/revisions/Gap12.md).

## 记号

<a name="notation-operator"></a>

$K_c$　$c>0$. 在 $L^2(-1,1)$ 中作用为 $-f''+cf$. 定义域为满足 $f'(\pm1)=(f(1)-f(-1))/2$ 的 $H^2$ 函数.

<a name="notation-space"></a>

$\mathcal H_c^s$　$D(K_c^{s/2})$, $s\ge0$. 范数 $\|f\|_{s,c}=\|K_c^{s/2}f\|_2$. 阶数 $s$ 对应算子幂次 $s/2$.

<a name="notation-family"></a>

$p_j$　$p_0=1,\ p_1=x$. 对 $m\ge2$, $p_{2m}=x^{2m}-\tfrac m{m-1}x^{2m-2}$, $p_{2m+1}=xp_{2m}$. 原族没有第 $2,3$ 项.

<a name="notation-closure"></a>

$V_N,\ S_\delta$　$N$ 为保留指标集. $V_N$ 是保留列在 $\mathcal H_c^s$ 中的闭复线性包. $S_\delta$ 记录 $m\ge2$ 中满足 $2m+\delta\in N$ 者. $\delta=0$ 为偶支, $\delta=1$ 为奇支.

<a name="notation-traces"></a>

$f^{(j)}(0)$　中心迹是内点 $0$ 的导数值, $j=0$ 表示函数值. 在原族适用范围内, 仅当 $s>j+1/2$ 时计入. 不等于端点边界条件.

<a name="notation-highBall"></a>

$\mathcal K_\delta$　固定 $c,\delta>0$ 时, $\mathcal H_c^{2+\delta}$ 的闭单位球. A13 与 A15 的证明中简写为 $K_\delta$, 区别于算子 $K_c$.

<a name="notation-fullSection"></a>

$E_M$　原族按次数排列的前 $M$ 个成员的线性包. 对 $M\ge2$, 它等于 $\Pi_{M+1}\cap\mathcal H_c^2$.

<a name="notation-supportSize"></a>

$\kappa_j$　第 $j$ 个新基向量在原多项式族的唯一有限表示中非零系数的个数, 不是展开成单项式的项数.

<a name="notation-spectrum"></a>

$\lambda_j$　区间 $(0,L)$ 上 $-u''=\lambda\rho u$ 的两端 Dirichlet 特征值, 从 $j=1$ 递增编号. 第 $j$ 个模态有 $j-1$ 个内零点. 特征值是角频率的平方.

<a name="notation-pair"></a>

$r_n,\ D_n$　$r_n=\lambda_{n+1}/\lambda_n$, $D_n=\lambda_{n+1}-\lambda_n$. 本文 $n$ 为较小特征值的编号, 不是密度的分段数.

<a name="notation-optical"></a>

$T$　$T=\int_0^L\sqrt{\rho(x)}\,dx$. 长 $h$ 的常密度块贡献 $h\sqrt\rho$, 在谱参数 $\lambda$ 处的相位长为 $h\sqrt{\lambda\rho}$.

<a name="notation-box"></a>

$\mathcal K_R$　$L=1$, 可测密度几乎处处满足 $1\le\rho\le R$, 按几乎处处相等识别. 一般界 $[a,b]$ 归一化后 $R=b/a$; 密度除以 $a$ 后, 比值不变, 谱隙乘以 $a$.

<a name="notation-candidate"></a>

$\nu(R),\ c_n(R)$　$\nu(R)$ 是首对比值最大值. $c_n(R)$ 是规定的 $2n+1$ 块等光学长度交替弦的比值. $\kappa=\sqrt R$ 是反差的平方根, 不表示幂域阶数.

<a name="notation-modes"></a>

$u_j$　取实特征函数, $\int_0^1\rho u_j^2=1$, $u_j'(0)>0$. 射击时另用 $u'(0)=1$ 来固定初值, 不要求同时满足质量归一化.

<a name="notation-switch"></a>

$f_n$　$f_n=\lambda_nu_n^2-\lambda_{n+1}u_{n+1}^2$. 在极大密度处, 正号选 $R$, 负号选 $1$; 极小密度则相反.

<a name="notation-residual"></a>

$x_i,\ F_i$　$x_1<\cdots<x_{2n}$ 是内跳点, $x_0=0,\ x_{2n+1}=1$. $F_i=f_n(x_i)/\lambda_{n+1}$, 其中模态和谱都随跳点和反差而变. $F=0$ 表示满足驻点方程.

## 参考文献

<a name="source-KreinA13Lecture"></a>

[《Sturm–Liouville 谱理论与左定空间》 · 隔项保留的整球误差](https://github.com/xsoc1/sl-spectral-theory-lecture-notes/blob/213bdb20bc5c2376efe8e2073871de113831bf21/chapters/20_higher_structure.tex#L576-L737). 2026-12-23 v1.0.1, 213bdb2, §20.6.5, 引理 20.6、命题 20.2 (PDF 230–233).

给出整球误差的三段估计及其低频证明.

<a name="source-KreinA13Report"></a>

[《三项定量结果的发表价值》 · 隔项保留的整球误差](../reports/krein-approximation-20261223/sources/A13.md). 2026-12-23 未刊研究报告, §§2.3–2.4, 推论 1 与超临界式 (页 4–5).

在低频估计的基础上分出秩一主项, 计算两个首项常数.

<a name="source-KreinA14Lecture"></a>

[《Sturm–Liouville 谱理论与左定空间》 · 保初段的稳定换基](https://github.com/xsoc1/sl-spectral-theory-lecture-notes/blob/213bdb20bc5c2376efe8e2073871de113831bf21/chapters/20_higher_structure.tex#L739-L957). 2026-12-23 v1.0.1, 213bdb2, §20.7, 引理 20.7、定理 20.7–20.8 (PDF 233–237).

给出所有初段的支撑下界和同一组基上的无穷子列构造.

<a name="source-KreinA14Report"></a>

[《三项定量结果的发表价值》 · 保初段的稳定换基](../reports/krein-approximation-20261223/sources/A14.md). 2026-12-23 未刊研究报告, §3.3, 推论 2 (页 7).

用中间系数泛函在每个足够长的初段末尾定位一列, 排除最终逐项节省.

<a name="source-KreinA15Lecture"></a>

[《Sturm–Liouville 谱理论与左定空间》 · 左半区间采样的密度分界](https://github.com/xsoc1/sl-spectral-theory-lecture-notes/blob/213bdb20bc5c2376efe8e2073871de113831bf21/chapters/19_widths.tex#L364-L509). 2026-12-23 v1.0.1, 213bdb2, §19.4.5, 定理 19.3, 习题 19.5 与解答 (PDF 212–216, 262).

给出左半区间采样的指数障碍, 只处理严格大于分界值的一侧.

<a name="source-KreinA15Report"></a>

[《三项定量结果的发表价值》 · 左半区间采样的密度分界](../reports/krein-approximation-20261223/sources/A15.md). 2026-12-23 未刊研究报告, §4.3, 推论 3 (页 9).

以扰动的 Chebyshev 网格补齐收敛侧, 包含临界点.

<a name="source-mahar"></a>

[T. J. Mahar, B. E. Willner. An Extremal Eigenvalue Problem](https://doi.org/10.1002/cpa.3160290505). Communications on Pure and Applied Mathematics 29 (1976), 517–529, pp. 517–519, §1, Theorems 1–2.

原文在有跳点数限制的分段连续类中研究首对比值的极值形状. 对完整可测类的推广与固定指标的最优性是不同的问题.

<a name="source-muntz"></a>

[E. Fricain, P. Lefèvre. L²-Müntz Spaces as Model Spaces](https://arxiv.org/pdf/1706.03347v2#page=3). arXiv:1706.03347v2 (2017) · Complex Analysis and Operator Theory 13 (2019), 127–139, 预印本 pp. 3–4, Theorems 2.1, 2.3.

Mellin 变换将纯幂与半平面的再生核联系起来. 原族的两项差及幂域范数需要另行处理.

<a name="source-scale"></a>

[C. Fischbacher, F. Gesztesy, P. Hagelstein, L. L. Littlejohn. Abstract Left-Definite Theory: A Model Operator Approach, Examples, Fractional Sobolev Spaces, and Interpolation Theory](https://arxiv.org/pdf/2408.01514v1#page=3). arXiv:2408.01514v1 (2024), pp. 3–4, Theorem 1.1.

采用正自伴算子的分数幂域作为左定空间. 本文的端点条件及 $7/2$ 阈值须由具体算子另证.

<a name="source-well"></a>

[J. Hedhly. Eigenvalue Ratios for Vibrating String Equations with Single-Well Densities](https://arxiv.org/pdf/2111.01728v1#page=4). arXiv:2111.01728v1 (2021), p. 2, 单阱定义; p. 4, Theorem 1, (2.4).

反例的对照原文. 取 $n=3,m=2$ 时该式声称上界为 $9/4$, 与本文的光滑对称单阱相矛盾. 不以该式为证明前提.

<a name="source-weyl"></a>

[P. Tilli, D. Zucco. Optimal Partitioning of an Interval and Applications to Sturm–Liouville Eigenvalues](https://arxiv.org/pdf/1905.02432v1#page=16). arXiv:1905.02432v1 (2019), p. 4, Remark 2.7; pp. 14–16, (21)–(22), Theorem 4.3(ii).

取 $p=1,q=0,w=\rho$ 得固定弦的谱渐近. 第 15 页另述第 $n$ 个模态的内零点数. 第十二隙证明另据 Zettl 的振荡定理编号; 此处只对照约定.
