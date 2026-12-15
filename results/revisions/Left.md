# 左定空间的稠密性, 展开与矩递推

2026-12-15. 解析修订稿, 未经机械验证. 行号均指链接的原稿. 下列替代段落同时替换各稿摘要, 结语和验证清单中的同一断言. 原实验记录仅作历史材料, 不以其替代证明. 退修定位见 [Abase](../../reports/reaudit-20261215/Abase.md), [Amoment](../../reports/reaudit-20261215/Amoment.md) 和 [OverviewA](../../reports/reaudit-20261215/OverviewA.md).

**共用记号.** 固定 $c>0$, $I=(-1,1)$, $\Pi=\mathbb C[x]$, 内积第一变量线性. 记 $\Delta f=f(1)-f(-1)$, $\mathcal Bf=(f'(1)-\Delta f/2,f'(-1)-\Delta f/2)^T$. 在 $L^2(I)$ 中取
$$
K_cf=cf-f'',\qquad D(K_c)=\{f\in H^2_{\rm Sob}(I):\mathcal Bf=0\},
\qquad \mathcal H_c^s=D(K_c^{s/2})\quad(s\ge0).
$$
记 $(f,g)_{s,c}=(K_c^{s/2}f,K_c^{s/2}g)_{L^2}$. 对 $\epsilon=0,1$, 写 $k_j=2j+\epsilon$, $X_j=x^{k_j}$. 逐支取
$$
p_\epsilon=X_0,\qquad p_{k_j}=X_j-\frac j{j-1}X_{j-1}\quad(j\ge2).
$$
两支合并的指标集是 $\mathcal D=\{0,1\}\cup\{4,5,\ldots\}$. 稠密性指有限线性包的闭包等于全空间. 除 Amoment-2 沿用原稿实空间外, 以下允许复系数.

## Abase-1 · 第二左定空间的完备性与两种逼近

[原稿 SL_h2_completeness_proof.tex](../../docs/SL_h2_completeness_proof.tex). 保留 99-105 行主定理, 111-141 行边界检验与消元, 145-169 行分部积分, 176-260 行谱分解与两支系数, 305-344 行矩唯一性路线. 第 33-35, 83-86 行通式限 $j\ge2$, 仿射两项单列. 第 38-39, 90-95, 370 行的问题出处为 [Jones, Littlejohn, Quintero Roba, Section 6, (25)-(26)](https://www.mdpi.com/2075-1680/14/2/115). 不保留第 362 行的优先权断言.

### 1.1 等距性与增长引理

替换 45-48, 170-171, 279-302, 346-353, 374-390, 431-433 行的相应论证, 补明 187-196 行的零频和谱下界. 对 $f,g\in D(K_c)$,
$$
-c[f'\overline g]_{-1}^1-c[f\overline{g'}]_{-1}^1
=-c\Delta f\,\overline{\Delta g}.
$$
两项各占一半, 正好形成原内积的负项. 从而
$$
(K_cf,K_cg)_{L^2}
=\int_I(f''\overline{g''}+2cf'\overline{g'}+c^2f\overline g)
-c\Delta f\,\overline{\Delta g}=(f,g)_{2,c}.
$$
反射分解后, 未移位的偶支为半区间 Neumann 问题, 奇支为 $y(0)=0,\ y'(1)=y(1)$. 奇支二次型非负, 因 $|y(1)|^2\le\int_0^1|y'|^2$. 两个正则分离自伴问题的零模态分别为 $1,x$, 故移位后最低特征值是二重的 $c$. 其余特征值为 $c+(l\pi)^2,c+\xi_l^2$, 其中 $l\ge1$, $\tan\xi_l=\xi_l$, $l\pi<\xi_l<(l+1/2)\pi$. 因此 $K_c:\mathcal H_c^2\to L^2$ 等距满射. 参见[谱系与紧逆的直接证明, 74-178 行](../../docs/SL_fractional_left_definite.tex#L74), 其中 107 行边界修正前只取微分表达式等式. 正移位保证严格正性, 不是单纯可逆的必要条件, 例如 $K_0-\mathrm{id}$ 也可逆.

记 $D_j=k_j(k_j-1)=2j(2j+2\epsilon-1)$, 对 $j\ge2$ 置
$$
A_j=D_j+\frac{cj}{j-1},\qquad B_j=\frac j{j-1}D_{j-1}=2j(2j+2\epsilon-3).
$$
这里及下文奇支的 $A_j,B_j$ 即原稿的 $A'_j,B'_j$. 求两次导数得 $K_cp_\epsilon=cX_0$ 和
$$
K_cp_{k_j}=cX_j-A_jX_{j-1}+B_jX_{j-2}.
\tag{1}
$$
每支各取 $u_0=0,u_1=1$, $cu_j=A_ju_{j-1}-B_ju_{j-2}$ ($j\ge2$). 这是三项二阶递推. 从 $0=u_0\le u_1$ 开始, 若 $u_{j-1}\ge u_{j-2}\ge0$, 则
$$
cu_j=(4j+cj/(j-1))u_{j-1}+B_j(u_{j-1}-u_{j-2})
\ge \max(c,4j)u_{j-1}.
$$
故单调性和
$$
u_j\ge (4/c)^{j-1}j!\quad(j\ge1)
\tag{2}
$$
同时成立. 第一步 $u_2=A_2/c$ 不用 $u_1/u_0$. 单有 $A_j-B_j\ge c$ 只能由此得到单调性, 阶乘下界另用了 $4j$.

若 $g\perp K_cp_n$ 对所有 $n\in\mathcal D$ 成立, 写 $\mu_k=(g,x^k)_{L^2}$. 则 $\mu_\epsilon=0$, $\mu_{2j+\epsilon}=\mu_{2+\epsilon}u_j$. 两支分别有
$$
|\mu_{2j+\epsilon}|\le\|g\|_{L^2}\sqrt{\frac2{4j+2\epsilon+1}}.
$$
与 (2) 比较得 $\mu_2=\mu_3=0$, 故全部矩为零. 多项式在 $L^2$ 中稠密给出 $g=0$. 经等距满射拉回, 原族在 $\mathcal H_c^2$ 中稠密.

### 1.2 固定系数的按次展开

以下命题及 1.3 替换 356-363 行. **对 $h=x^2$ 或 $x^3$, 存在唯一一列固定系数, 使 $\sum_{n\in\mathcal D} b_n K_cp_n$ 按次数递增在 $L^2$ 收敛到 $h$.** 对每个 $R>1$, 截至次数 $N$ 的误差为 $O_{c,R}(R^{-N})$. 这是两种特定右端的结论, 不由稠密性直接推出.

**证明.** 取 $h=X_1$, 令
$$
F_j=\frac{(2j+\epsilon)!}{c^j},\qquad
f=\frac{X_1}{c}+\frac{D_1X_0}{c^2}
+t\sum_{j=0}^\infty\frac{X_j}{F_j}
=\sum_{j=0}^\infty b_j^* X_j,\qquad
t=-\left(c\sum_{j\ge1}\frac j{F_j}\right)^{-1}.
$$
幂级数为整函数, $F_j/F_{j-1}=D_j/c$ ($j\ge1$), 因此级数部分满足齐次方程而 $cf-f''=h$. 同一奇偶性下 $\mathcal B X_j=2j(1,(-1)^{\epsilon+1})^T$, 故 $t$ 的选取恰使 $\sum_{j\ge1}j b_j^*=0$, 即 $f=K_c^{-1}h$.

置另一支的系数全为零, 本支取
$$
b_\epsilon=b_0^*,\qquad b_{k_j}=\frac1j\sum_{l\ge j}l b_l^*\quad(j\ge2).
$$
于是 $-2b_{k_2}=b_1^*$, $b_{k_j}-(j+1)b_{k_{j+1}}/j=b_j^*$ ($j\ge2$). 对任意 $R>1$,
$$
\sum_{j\ge2} j^2 R^{k_j}|b_{k_j}|
\le\sum_{l\ge2}l^3 R^{k_l}|b_l^*|<\infty.
$$
因 $\|p_{k_j}\|_{C^2[-1,1]}=O(j^2)$, 可在 $C^2$ 中整理级数得 $f=\sum b_n p_n$, 逐项作用 $K_c$ 即得所述收敛和误差.

反之, 若某列系数的按次部分和在像空间中收敛到 $h$, 逆像部分和在 $\mathcal H_c^2$ 中收敛到 $f$, 从而一致收敛. 实际上 $\|v\|_{L^2}\le c^{-1}\|K_cv\|_{L^2}$, $\|v''\|_{L^2}\le2\|K_cv\|_{L^2}$, 写 $v=v(0)+xv'(0)+\int_0^x(x-t)v''(t)\,dt$ 即可先控制仿射部分的 $L^2$ 范数再控制一致范数. 由于 $p_{k_j}(1)=-1/(j-1)$, 任一支上的系数必为 $o(j)$. 所以在 $|x|<1$ 内级数局部绝对一致收敛, 可比较 Taylor 系数. 两列之差在仿射项上为零, 在 $X_1$ 上给出 $-2(b_{k_2}-\widetilde b_{k_2})=0$, 此后逐项相等. 这也排除了另一支的非零系数. 证毕.

### 1.3 有限维最佳投影

替换 406-410 行, 并供 Abase-2 的投影使用. 对 $t=0,1$, 记 $E_{t,\epsilon}(N)$ 为 $x^{2+\epsilon}$ 到 $\operatorname{span}\{K_cp_n:n\in\mathcal D,n\le N\}$ 的 $\mathcal H_c^t$ 距离. 最佳投影逐阶唯一, 系数允许随 $N$ 改变. 对 $N\ge3$ 令 $J=\lfloor(N-\epsilon)/2\rfloor$, $U=(u_0,\ldots,u_J)^T$. 以 $X_0,\ldots,X_J$ 为基写 Gram 矩阵 $G_t$, 其中 $k=k_i,l=k_j$,
$$
(G_0)_{ij}=\frac2{k+l+1},\qquad
(G_1)_{ij}=\frac{2kl}{k+l-1}+\frac{2c}{k+l+1}-2\epsilon.
$$
后一式来自下节的型公式. 两支正交. 在本支内, $X_j\mapsto u_j$ 定义的线性泛函由 (1) 消去全部 $J$ 个像列, 而这些列次数不同, 恰张成其核. 泛函在 $X_1$ 上取值 $1$, 对偶范数平方为 $U^T G_t^{-1}U$, 故
$$
E_{t,\epsilon}(N)^2=\frac1{U^T G_t^{-1}U},\qquad
E_{t,\epsilon}(N)\le\frac{\|X_J\|_{t,c}}{u_J}.
\tag{3}
$$
由 (2) 及 $\|X_J\|_{t,c}=O_c(\sqrt J)$ 可知, 对每个 $R>1$ 右边都是 $O_{c,R}(R^{-N})$. 具体地, $N\le2J+2$, 而 $(cR^2/4)^J\sqrt J/J!\to0$. 这是独立于 1.2 的最佳逼近界.

$c=3$ 时用 (1) 的递推生成 $U$, 解有理方程 $G_0v=U$ 后取 $1/(U^Tv)$, 得到以下**残差平方**:
$$
\begin{array}{c|cc}
N&E_{0,0}(N)^2&E_{0,1}(N)^2\\ \hline
6&4/16566039&4/77973\\
10&2/732351305655255&8/5135148938205\\
16&4/288146188513565258126347461789&8/398616202315845472920179211
\end{array}
$$
原数表和机器精度断言撤回. 1.2 的固定系数也不推出 Schauder 基性: [余有限删项稿 908-911 行](../../docs/SL_cofinite_all_orders.tex#L908) 表明删去 $p_6$ 仍稠密, 因而不存在对应的连续坐标泛函.

## Abase-2 · 第三左定空间的型矩与完整原族窗口

[原稿 SL_h3_completeness_proof.tex](../../docs/SL_h3_completeness_proof.tex). 保留 76-82 行主定理, 93-125 行等距传输和系数, 131-155 行的矩等式, 169-243 行的增长矛盾, 247-281 行的低阶推论及四阶反例. 第 33-42, 150, 158-163, 180-181, 239, 282, 322, 328, 341-345 行的解释和范围改如下.

### 2.1 取矩以前先确定型域

补入 62-70 行. 在 $H^1_{\rm Sob}(I)$ 上定义
$$
q_c(f,g)=\int_I f'\overline{g'}-\frac12\Delta f\,\overline{\Delta g}
+c\int_I f\overline g .
$$
置 $a=\Delta f/2$, $v=f-ax$, 则 $q_c(f,f)=\|v'\|_{L^2}^2+c\|f\|_{L^2}^2$. 减去均值 $v_I$ 后有 $\|v-v_I\|_{L^2}\le2\|v'\|_{L^2}$, 将 $f=ax+v_I+(v-v_I)$ 投影到 $x$ 方向得
$\sqrt{2/3}|a|\le\|f\|_{L^2}+2\|v'\|_{L^2}$. 故型范数与普通一阶 Sobolev 范数等价. 对 1.1 的一组完备标准正交本征系中的每个 $e$ 和任意 $g\in H^1_{\rm Sob}$, 分部积分得 $q_c(e,g)=\lambda_e(e,g)_{L^2}$. 若 $g$ 与全部 $e$ 型正交, 则由谱的完备性 $g=0$. 因而有限谱和在闭型空间中稠密, 且其型范数平方为 $\sum_e\lambda_e|(g,e)_{L^2}|^2$. 两种完备化都连续嵌入 $L^2$, 遂有 $\mathcal H_c^1=H^1_{\rm Sob}$, $(\cdot,\cdot)_{1,c}=q_c$. 另见[整数阶稿 29-73 行](../../docs/SL_integer_left_definite_riesz_systems.md#L29).

每个 $p_n\in D(K_c)$, $K_cp_n\in\Pi\subset\mathcal H_c^1$, 故 $p_n\in\mathcal H_c^3$. 在谱坐标中乘 $\lambda_e$ 把 $\mathcal H_c^3$ 等距映到 $\mathcal H_c^1$, 逆为逐项除以 $\lambda_e$.

### 2.2 型矩递推不要求边界项消失

对任意 $w\in\mathcal H_c^1$, 记 $M_k=q_c(w,x^k)$. 内积对第二变量共轭线性, 因 (1) 的系数为实数, 直接得到
$$
q_c(w,K_cp_{k_j})=cM_{k_j}-A_jM_{k_{j-1}}+B_jM_{k_{j-2}}\quad(j\ge2).
\tag{4}
$$
这里没有分部积分. 例如将 $M_2$ 分部积分反而得到
$$
M_2=2(w(1)+w(-1))-2\int_I w+c\int_I wx^2,
$$
而 $\Delta(x^2)=0$. 若 $w$ 正交于所有像列, 则 (4) 为零, $M_0=M_1=0$. 所以两支分别有 $M_{2j+\epsilon}=M_{2+\epsilon}u_j$, 且
$$
|M_{2j+\epsilon}|\le\|w\|_{1,c}
\left(\frac{2k_j^2}{2k_j-1}+\frac{2c}{2k_j+1}-2\epsilon\right)^{1/2}
=O_{c,w}(\sqrt j)\quad(j\ge1).
$$
由 (2) 得 $M_2=M_3=0$. 以多项式逼近 $w'$ 于 $L^2$, 从 $-1$ 积分并加 $w(-1)$, 即得 $w$ 的型范数多项式逼近. 故矩全零给出 $w=0$. 这证明像列在 $\mathcal H_c^1$ 中稠密, 原族在 $\mathcal H_c^3$ 中稠密. 下界 (2) 是固定指数因子乘阶乘, 无须称为超阶乘.

对 $0\le s\le3$, 谱截断 $E([c,N])f\in\mathcal H_c^3$ 在 $\mathcal H_c^s$ 中逼近 $f$, 再由 $\|g\|_{s,c}\le c^{(s-3)/2}\|g\|_{3,c}$ 传输误差. 这包含两个端点. $K_cp_4$ 为偶函数且导数在 $\pm1$ 为 $\mp24$, 故 $p_4\notin D(K_c^2)$. 以上是本稿矩方法的范围.

### 2.3 独立的分数阶结果

第 42, 282 行中 $3<s<7/2$ 的历史空白由[分数阶稿 243-316, 320-495 行](../../docs/SL_fractional_left_definite.tex#L243) 填补. 对每个固定 $c>0$, 原族全体在 $0\le s<7/2$ 属于 $\mathcal H_c^s$ 且稠密. 对 $s\ge7/2$, 逐项只剩仿射两项, 不稠密. 理由如下.

对与 $p_{k_j}$ 同奇偶的归一化高频模态 $e_l$, 取偶支 $\omega_l=l\pi$, $e_l=\cos(\omega_l x)$, 奇支 $\omega_l=\xi_l$, $e_l=\sin(\xi_l x)/|\sin\xi_l|$. 分部积分两次给出对同奇偶多项式 $p$ 的公式
$$
(p,e_l)_{L^2}
=\frac{2(-1)^l(p'(1)-\epsilon p(1))-(p'',e_l)_{L^2}}{\omega_l^2}.
$$
奇支用了 $\xi_l\cos\xi_l=\sin\xi_l$ 及 $\|\sin(\xi_l x)\|_{L^2}=|\sin\xi_l|$. 原族首层残差为零, 次层为 $p_{k_j}'''(1)-\epsilon p_{k_j}''(1)=4j(4j+2\epsilon-5)>0$ ($j\ge2$). 复用公式, 对四阶导数再估一次得
$$
(p_{k_j},e_l)_{L^2}
=-\frac{8j(4j+2\epsilon-5)(-1)^l}{\omega_l^4}+O_j(l^{-6}).
$$
所以谱范数平方的尾部与 $\sum_l l^{2s-8}$ 同敛散, 临界处发散. 特别地 $p_4$ 的余弦系数恰为 $-48(-1)^l/(l\pi)^4$.

稠密性另需逼近. $f,K_cf\in D(K_c)$ 等价于 $f\in H^4_{\rm Sob}$ 且 $Tf=(\mathcal B f,\mathcal B(f''))=0$, 由 $f''=cf-K_cf$ 和边界条件双向可见. $T$ 在 $x^2,x^3,x^4,x^5$ 上的矩阵为分块上三角, 对角块行列式为 $8,1920$, 故存在固定多项式右逆 $R$. 用多项式在 $L^2$ 逼近 $f^{(4)}$, 积分四次并匹配左端低阶导数得 $r_i\to f$ 于 $H^4_{\rm Sob}$. 迹连续, 所以 $r_i-RT r_i$ 在同一范数下也趋于 $f$, 且属于 $D(K_c^2)$. 域内 $K_c^2 f=f^{(4)}-2cf''+c^2f$, 故有 $\mathcal H_c^4$ 收敛. 这些相容多项式经首项消元均属 $\operatorname{span}\{p_n\}=\Pi\cap D(K_c)$. 将2.2 的谱截断的阶数 $3$ 换成 $4$, 再使用逐项成员性, 即得整个窗口的结论. 相容组合在四阶仍可稠密, 不表示每一项在四阶有定义.

### 2.4 精确距离与三阶探索的范围

替换 290-309 行的数值解释. (4) 的恒等式对任意测试 $w$ 成立, 等于零则另需正交性. 增长与上界的比较是 $u_j/\sqrt j\to\infty$, 不指定 $w$ 和界常数时撤回单个量级. $c=3$ 时按 (3) 用 $G_1$ 解有理方程, 在次数上限 $18$ 得
$$
\begin{aligned}
E_{1,0}(18)^2&=\frac{5059256581630939528}{46815976517945923043939406674157594336478835457015},\\
E_{1,1}(18)^2&=\frac{115137613584585992}{652851350691414741862724829624378141918429897}.
\end{aligned}
$$
即约 $1.081\cdot10^{-31},1.764\cdot10^{-28}$. 原浮点结果不用作真实距离或误差界. 第 304-309 行的乘积解, 比值和最小支按 OverviewA-2 的尺度与初值读取.

## Abase-3 · 正交逆像, 代数闭式与真实的多项式系

[原稿 SL_hs_orthogonal_systems_proof.tex](../../docs/SL_hs_orthogonal_systems_proof.tex). 保留 26-39 行的撤回, 将域判别补至 $s=2,3$. 74-96 行按本文复内积读取, 155-164 行等距传输保留. 以下替换 46-65, 100-153, 166-203 行的主张和证明, 同步限定 207-256 行系数公式, 258-320 行根与完备性结论及 325-379 行相关解释. 旧形式计算只对应下面的代数对象.

### 3.1 两种逆像

设 $s=2r+\ell$, $r\ge0$ 为整数, $\ell=0,1$. 记 $P_n$ 为 $P_n(1)=1$ 的 Legendre 多项式, $S_n=P_n-P_{n-2}$, $P_{-2}=P_{-1}=0$. 用 $\kappa_n$ 指原稿的多项式 $K_n$, 以区别于算子. 定义
$$
\begin{gathered}
a_0=a_1=a_2=a_3=1,\qquad
a_{n+2}=a_n\left(1+\frac{4n^2-1}{c}\right)
+\frac{2n+1}{2n-3}(a_n-a_{n-2})\quad(n\ge2),\\
\kappa_n=\sum_{i=0}^{\lfloor n/2\rfloor}a_{n-2i}S_{n-2i},
\qquad W_n^0=P_n,\quad W_n^1=\kappa_n .
\end{gathered}
$$
第 217-227 行的有限和表示对 $m\ge1$ 使用, $a_0,a_1$ 单列, 见 [Jones, Littlejohn, Quintero Roba, Theorems 2, 5](https://www.mdpi.com/2075-1680/14/2/115).

两支 $W_n^\ell$ 在 $\mathcal H_c^\ell$ 完备正交, 范数平方分别为 $h_n=2/(2n+1)$ 与 $ch_n a_n a_{n+2}$. 为核实奇支, $n\ge2$ 时 $S_n(\pm1)=0,\ S_n'=(2n-1)P_{n-1}$. 因而型 Gram 矩阵仅在主对角和距离 $2$ 的两条线上非零:
$$
q_c(S_n,S_n)=2(2n-1)+c(h_n+h_{n-2}),\qquad
q_c(S_n,S_{n-2})=-ch_{n-2}.
$$
首两项对角元为 $ch_0,ch_1$, 因 $1,x$ 的导数型部分为零. 代入递推得 $q_c(\kappa_n,S_n)=ch_n a_{n+2}$, 首两项也成立. 从 $\kappa_n=\kappa_{n-2}+a_n S_n$ 可见 $q_c(\kappa_n,S_{n-2})=0$, 再向下由带状结构归纳, 得与所有低次多项式正交及所述范数. 递推使两条 $a$ 链均非减且正, 故次数恰为 $n$, 有限线性包为 $\Pi$, 由 2.1-2.2 得完备性.

**真逆.** $T_n^{(s)}=K_c^{-r}W_n^\ell$ 在 $\mathcal H_c^s$ 完备正交, 范数与 $W_n^\ell$ 相同, 因谱坐标乘 $\lambda^r$ 给出到 $\mathcal H_c^\ell$ 的等距满射. 当 $r\ge1$ 时只有 $T_0^{(s)},T_1^{(s)}$ 为多项式.

**代数逆.** 令 $L=c-D^2:\Pi\to\Pi$, $D=d/dx$. 它在每个次数截断上三角可逆. 记 $Q_n^{(s)}=L^{-r}W_n^\ell$. 原稿的闭式仅适用于此对象:
$$
L^{-r}p=\sum_{i=0}^{\lfloor\deg p/2\rfloor}
\binom{r+i-1}{i}c^{-r-i}p^{(2i)}\quad(r\ge1),\qquad L^0p=p .
$$
上式对非零多项式按次数截断, 零多项式映为零. 这是对幂零的 $D^2$ 作有限二项展开. 以 $(L^rp,L^rq)_{\ell,c}$ 完备化 $\Pi$, 则 $L^r$ 延为到 $\mathcal H_c^\ell$ 的等距满射, 所以 $Q_n^{(s)}$ 在该完备化中完备正交且次数为 $n$. 到真实幂域的酉映射是 $K_c^{-r}L^r$ 的连续延拓, 不是多项式代表上的恒等映射 ($r\ge1$).

**域判别的证明.** 令 $F(p)=p'(1)-\Delta p/2$. 由 $P_k'(1)=k(k+1)/2$ 得 $F(P_k)\ge0$, 且 $k\ge2$ 时严格正. $F(S_k)=2k-1$ ($k\ge2$), $F(S_0)=F(S_1)=0$, 故 $F(\kappa_n)>0$ ($n\ge2$). 由
$$
P_k'=\sum_{\substack{0\le i<k\\k-i\ {\rm odd}}}(2i+1)P_i
$$
(逐次使用 $S_k'$ 公式及 $P_1'=P_0$), $P_n'$ 和 $\kappa_n'$ 均有非负 Legendre 展开, 继续求导仍然如此. 因此 $F((W_n^\ell)^{(2i)})\ge0$ ($i\ge1$). 代数逆的系数全正, $n\ge2$ 时 $F(Q_n^{(s)})\ge c^{-r}F(W_n^\ell)>0$. 对 $r\ge1$, $\mathcal H_c^s\subset D(K_c)$, 所以 $Q_n^{(s)}$ 出域. 若真逆像是多项式, 则它在域内满足 $L^rT_n^{(s)}=W_n^\ell$, 必与代数逆像相等, 矛盾. $n=0,1$ 时两种逆像均为 $c^{-r}x^n$.

### 3.2 逐次正交化究竟得到什么

替换 197-202, 314-320 行. 在上述多项式完备化中, $Q_n^{(s)}$ 与对**全部单项式**按次 Gram-Schmidt 所得各项只差非零倍数, 因为它们逐次张成同一多项式截断. 不能改为对稀疏族正交化. 后者的每一有限步都落在 $\Pi\cap D(K_c)$ 中, 其中没有二次或三次多项式, 连 $s=1$ 的 $\kappa_2=P_2$ 也得不到. 在真实域中 $s\ge2$ 时 $x^2$ 已经出域, 原举例 $(K_2,K_4)_{2,c}$ 无定义. 原族在成员窗口内也不正交, 因 $(p_4,1)_{s,c}=c^s\int_I p_4=-14c^s/15$.

**真正的整数阶正交多项式替代系.** 以下构造仍给出每个整数 $s\ge1$ 的显式有限公式, 但次数必须随域条件改变. 取
$$
T_r f=(\mathcal B(f^{(2i)}))_{0\le i<r}.
$$
由[整数阶域公式, 63-83 行](../../docs/SL_integer_left_definite_riesz_systems.md#L63), $\mathcal H_c^s=\{f\in H^s_{\rm Sob}:T_r f=0\}$. 具体地, 从 $s=0,1$ 起用 $f\in D(K_c), K_cf\in\mathcal H_c^{s-2}$ 递推, $f''=cf-K_cf$ 给出 Sobolev 正则性, $\mathcal B((K_cf)^{(2i)})=c\mathcal B(f^{(2i)})-\mathcal B(f^{(2i+2)})$ 双向给出条件. 域内 $\|f\|_{s,c}=\|L^rf\|_{\ell,c}\le C_{s,c}\|f\|_{H^s_{\rm Sob}}$, 这里 $L^r$ 取相应微分表达式.

令 $C_r=(T_rx^2,\ldots,T_rx^{2r+1})$. 按相邻偶奇两列分块, 矩阵为分块上三角, 第 $i$ 个对角块 ($0\le i<r$) 的两列是
$$
\frac{(2i+2)!}{2!}(2,-2)^T,\qquad
\frac{(2i+3)!}{3!}(2,2)^T.
$$
所以 $R_r=(x^2,\ldots,x^{2r+1})C_r^{-1}$ 为右逆. 对 $r=0$ 约定 $R_rT_r=0$. 令
$$
\mathcal D_r=\{0,1\}\cup\{2r+2,2r+3,\ldots\},\qquad
v_n=(\mathrm{id}-R_rT_r)x^n\quad(n\in\mathcal D_r).
$$
它们首一, 且张成所有域内多项式, 因修正映射消去 $2,\ldots,2r+1$ 次单项式, 在核上为恒等. 用多项式逼近 $f^{(s)}$ 于 $L^2$ 并积分 $s$ 次匹配左端低阶迹, 再施此有界修正, 如 2.3 即得域内稠密性.

对 $J_n=\{i\in\mathcal D_r:i<n\}$, 取 $G=((v_i,v_j)_{s,c})_{i,j\in J_n}$, $b=((v_n,v_j)_{s,c})_{j\in J_n}$ 为行向量. 则
$$
V_n=v_n-\sum_{i\in J_n}(bG^{-1})_i v_i
$$
为空和时取 $v_n$, 其余情形 $G$ 正定. 各内积可用 $L^r$ 的二项式, 2.1 的型及单项式积分有限算出. 代入即见 $V_n$ 与全部前列正交, 首项和各截断的张成空间不变, 故所得系完备. $r=1$ 时这给出与 $p_n$ 相同的首一正交化, 而非逐项相同的输入. 例如 $v_6=x^6-3x^2=p_6+3p_4/2$. 确切地说, 固定任一截断次数 $N$, 两族在 $n\le N$ 的允许指标上均为首一域内多项式. 由上面的可逆矩阵, 次数不超过 $N$ 的域内多项式空间维数为 $|\mathcal D_1\cap[0,N]|$ (当 $N<4$ 时仅有相应的仿射项). 两族各按互异首项线性无关, 遂同为该空间的基. 因而 $v_n-p_n$ 落在共同的低阶空间内, 减去向该空间的正交投影即得相同的 $V_n$, 对应 $s=2,3$ 的真实稀疏正交化. 没有同一完备多项式系可逐项用于所有整数阶: 任意次数 $d\ge2$ 取 $2r+1\ge d$ 后, 上述可逆矩阵排除了该次数.

### 3.3 根的位置只针对代数多项式

第 260 行 $s=1$ 时 $\kappa_n$ ($n\ge1$) 的 $n$ 个根均为 $(-1,1)$ 内的实单根, 此结论按 [同一文献 Theorem 4](https://www.mdpi.com/2075-1680/14/2/115) 保留. 263-290 行取 $Q_4^{(2)}=L^{-1}P_4$. 补全端点并替换 291-304, 315 行: 令 $z=x^2$, 则 $8cQ_4^{(2)}=35z^2+(420/c-30)z+840/c^2-60/c+3$. 判别式为 $480(c-c_1)(c-c_2)/c^2$, $c_{1,2}=(35\mp7\sqrt{15})/2$. 两根之积恒正, 和为 $6/7-12/c$. 故 $0<c<c_1$ 时有四个纯虚根, $c_1<c<c_2$ 时四根均非实且非纯虚, $c>c_2$ 时两个 $z$ 都正且和小于 $1$, 四个实根都在 $(-1,1)$. 在 $c_1,c_2$ 处分别得到一对二重纯虚根, 一对二重实根. 当 $c\to\infty$ 时, 对固定 $r,n$ 有 $c^rQ_n^{(2r+\ell)}\to P_n$ 逐系数成立, 因 $a_n\to1$ 且 $S_k$ 的同奇偶和望远镜相消. 在 $P_n$ 各单根两侧取互不相交的变号区间, 得充分大 $c$ 时实单根恢复. 所以撤回 $s\ge2$ 时一律非实的说法.

## Abase-5 · 跳变准则的逐项条件与对角临界

[原稿 SL_denseness_criteria.tex](../../docs/SL_denseness_criteria.tex). 保留 58-117 行框架和矩刻画, 122-154 行一阶充分条件, 158-174 行增长引理, 202-246 行带成员条件的两步传输及低阶应用. 单幂界 $Ck^\beta$ 从 $k=1$ 起用, 或等价地取 $C'(k+1)^\beta$ 包含 $k=0$. 第 136 行的逼近列指任意多项式而非待证稠密的稀疏列. 第 45, 246, 332 行的完整窗口引自 2.3 所列独立证明.

### 4.1 两支均须核对归纳假设

替换 33-36, 176-198, 346-347 行. 设 $\Pi\subset H$ 且稠密, $H$ 为 Hilbert 空间, 存在有限实数 $\beta$ 和常数 $C$ 使 $\|x^k\|_H\le C(k+1)^\beta$. 取 $c_0>0$, $q_\epsilon=c_0X_0$. 两支分别取实系数
$$
q_{k_j}=c_0X_j-A_jX_{j-1}+B_jX_{j-2}\quad(j\ge2).
$$
本节的 $A_j,B_j$ 为一般系数, 奇支独立取值. 假设对两支各有
$$
B_j\ge0,\qquad A_j-B_j\ge c_0\quad\text{对每个 }j\ge2,
\qquad
m^{-d}\prod_{j=2}^m\frac{A_j-B_j}{c_0}\ \longrightarrow\ \infty
\quad\text{对每个 }d>0 .
$$
则 $\{q_n:n\in\mathcal D\}$ 在 $H$ 完备.

**证明.** 正交元 $w$ 的矩 $M_k=(w,x^k)_H$ 满足 $M_\epsilon=0$, $M_{2j+\epsilon}=M_{2+\epsilon}u_j$, 其中 $u_0=0,u_1=1,c_0u_j=A_ju_{j-1}-B_ju_{j-2}$. 由
$$
c_0u_j=(A_j-B_j)u_{j-1}+B_j(u_{j-1}-u_{j-2})
$$
从 $j=2$ 归纳, 得 $u_j\ge u_{j-1}$ 且 $u_m$ 不小于所列乘积. 而 $|M_{2m+\epsilon}|\le C\|w\|_H(2m+\epsilon+1)^\beta$, 故 $M_2=M_3=0$. 多项式稠密给出 $w=0$.

**仅保留乘积增长时结论为假.** 取 $c_0=1$, 两支同取 $(A_2,B_2)=(1/2,0)$, $(A_3,B_3)=(2,1)$, $j\ge4$ 取 $(j,0)$. 差的乘积为 $m!/12$ ($m\ge3$), 却有 $u_2=1/2,\ u_3=0$, 此后全零. 在下述 $H_\beta$ 取 $\beta=1$, $w=x^2/9+x^4/50$ 的矩仅 $M_2=1,M_4=1/2$ 非零, 两支正交条件全部成立. 这反驳省略逐项条件的版本, 不把该充分条件说成必要条件.

### 4.2 复矩的可表示性

替换 261-273, 284-290 行. 对原族 $p_n$, 正交条件等价于 $M_0=M_1=0$, $M_{2m+\epsilon}=mM_{2+\epsilon}$ ($m\ge1$), 因 $m\ge2$ 时一步比例为 $m/(m-1)$. 这也解释了一阶条件 $\beta<1$ 为什么充分. 对 $\beta\ge0$ 的对角完备化 $H_\beta$, $(x^i,x^k)_\beta=\delta_{ik}(k+1)^{2\beta}$, 表示元的系数为 $w_k=M_k(k+1)^{-2\beta}$, 故
$$
\|w\|_\beta^2
=\sum_{m\ge1}\frac{m^2|M_2|^2}{(2m+1)^{2\beta}}
+\sum_{m\ge1}\frac{m^2|M_3|^2}{(2m+2)^{2\beta}}.
$$
每个非零初矩对应的权重 $m^2/(2m+1+\epsilon)^{2\beta}\sim 2^{-2\beta}m^{2-2\beta}$. 在 $\beta=3/2$ 仍调和发散. 所以 $\beta\le3/2$ 时完备, $\beta>3/2$ 时可取 $(M_2,M_3)=(1,0)$ 或 $(0,1)$ 得非零正交元. 另若权重改为 $(k!)^2$, 取 $w_{2m}=m/((2m)!)^2$, 奇项为零, 范数平方为 $\sum_{m\ge1}m^2/((2m)!)^2<\infty$, 也不完备. 这是另一种权重, 不把它当作有限的 $\beta$.

第 292-318 行的高阶形式算表不作幂域依据. 单幂范数的多项式界没有给出一般非对角内积中的矩可表示性, 上述临界只适用于该对角族.

## Amoment-2 · A5 的扰动界控制乘积而非对数

[原稿 SL_stability_moment_jump.tex](../../docs/SL_stability_moment_jump.tex). 保留 38-88 行的空间与独立窗口引用, 92-170 行的下界和两个充分条件, 175-288 行的实际解判据, 纯乘积模型和反例, 292-328 行的定理和系数展开, 340-390 行的域障碍与反例. 下段替换 329-337 行, 与[局部勘误](../ERRATA.md)同一增长对象.

### 5.1 两支的显式扰动条件

沿用 4.1 的跳变结构, 此处 $H$ 为实 Hilbert 空间, $\Pi$ 取实多项式, 实多项式仍在 $H$ 中稠密, 单幂界取原稿的 $\beta\ge0$, $c_0=c>0$. 设 $\widetilde p_{k_j}=X_j-\alpha_j X_{j-1}$, $\alpha_j=j/(j-1)+\delta_j$, 奇支的 $\delta_j$ 即 $\delta'_j$. 形式像 $q_{k_j}=L\widetilde p_{k_j}$ 满足
$$
A_j^\delta=D_j+c\alpha_j,\qquad B_j^\delta=\alpha_jD_{j-1},\qquad
A_j^\delta-B_j^\delta=4j-\delta_jD_{j-1}+c\alpha_j .
$$
若两支每个 $j\ge2$ 都有 $|\delta_j|\le1/(8j)$, 则 $\alpha_j>1,\ 0\le D_{j-1}\le4j^2$, 故 $B_j^\delta\ge0$ 且 $A_j^\delta-B_j^\delta\ge c+7j/2$. 对各自的实际基本解 $u$ 使用 4.1 的归纳得
$$
\log u_m\ge S(m):=\sum_{j=2}^m\log\frac{A_j^\delta-B_j^\delta}{c}
\ge\sum_{j=2}^m\log\left(1+\frac{7j}{2c}\right)
\ge(m-1)\log(1+7/c).
$$
因此 $S(m)/\log m\to\infty$, 对每个 $d>0$ 有 $u_m/m^d\ge\exp(S(m)-d\log m)\to\infty$. 两支满足 4.1, 形式像族完备. 取零扰动时 $S(m)=\sum_{j=2}^m\log(4j/c+j/(j-1))=\Theta_c(m\log m)$, 可由后半段下界及全段上界看出. 超多项式增长的是 $\exp S(m)$ 和 $u_m$, 不是 $S(m)$.

### 5.2 适用范围

对一般实系数跳变族, 在对角 $H_\beta$ 中 ($\beta$ 为任意有限实数), 以两支实际解 $u_m^{(\epsilon)}$ 代替 4.2 的矩公式中乘初矩的因子 $m$, 得完备当且仅当两级数
$$
\sum_{m\ge1}\frac{|u_m^{(\epsilon)}|^2}{(2m+\epsilon+1)^{2\beta}}
\quad(\epsilon=0,1)
$$
都发散. 这是正交元系数的范数判据, 不需单调性. 若某支收敛, 令其初矩为 $1$, 另一支为零即可. 两支均取 $B_j=0$ 时才在原稿两个模型中直接使用乘积等式: $A_j/c_0=1+C/j$ 给 $u_m\asymp m^C$, $1+C/(j\log j)$ 给 $u_m\asymp(\log m)^C$ ($C>0$), 因对数与增量之差绝对可和. 相应完备范围为 $\beta\le C+1/2$ 与 $\beta\le1/2$, 等号均保留. $c_0=1,A_j=3,B_j=2$ 时乘积为 $1$, 实际解却是 $2^m-1$.

非零 $\delta_j$ 在该项产生第一端残差 $-2(j-1)\delta_j$, 因此必出 $D(K_c)$. 另在形式像问题中也不能只控制尾部. 原稿 355-390 行取 $c=3$, $g=(3x^2-1)/2$ 和
$$
\delta_j=\frac{6j(2j+5)}{(j-1)(2j+3)(4j^2-6j-7)}
$$
于偶支, 奇支不动. 直接积分得 $(g,Lx^{2j})=-4j(4j^2+2j-9)/((2j+1)(2j+3))$, 相邻两值的比就是 $\alpha_j$. 故 $g$ 消去全部偶支高列, 也消去 $1$ 及全部奇列. $\delta_j\sim3/(2j^2)$, 却有 $\alpha_2=-22/7$ 使 $B_2^\delta<0$, 并不满足全指标条件.

## OverviewA-1 · 第二阶综述中的谱矩, 增长与稳定性

[原稿 SL_h2_research_summary.tex](../../docs/SL_h2_research_summary.tex). 保留 36-49, 67-76 行的模型与结论, 112-127 行作为类比, 131-147 行的两支系数和初矩. 54-63 行问题出处同 Abase-1. 191-220 行仅为历史过程.

**替换 50-52, 100-110 行.** 两个高次通式只取 $n\ge2$, $1,x$ 另列. 谱矩确有闭式: 对任意整数 $k\ge0$,
$$
\int_{-1}^1x^k e^{i\omega x}\,dx
=i^{-k}\frac{d^k}{d\omega^k}\left(\frac{2\sin\omega}{\omega}\right).
$$
有界区间上可逐次在积分号下求导, $\omega=0$ 取连续延拓. 对实频率取虚部即得正弦矩. 路线 A 未由这些转换公式解出全部正交条件, 并非正弦矩没有闭式.

**替换 149-168, 185-190 行.** 设 $g$ 正交于全部 $K_cp_n$, $\mu_k=(g,x^k)_{L^2}$. 仿射像先给 $\mu_0=\mu_1=0$. 原稿两支都有
$$
A_j-B_j=A'_j-B'_j=4j+\frac{cj}{j-1},\qquad B_j,B'_j\ge0.
$$
以 $0,1$ 为初值的两支基本解分别记 $u_j,u'_j$. 用 $cu_j=(A_j-B_j)u_{j-1}+B_j(u_{j-1}-u_{j-2})$ 及其奇支版本归纳, 得两者均不减且至少为 $(4/c)^{j-1}j!$. 而
$$
|\mu_2|u_j=|\mu_{2j}|\le\|g\|_{L^2}\sqrt{2/(4j+1)},\qquad
|\mu_3|u'_j=|\mu_{2j+1}|\le\|g\|_{L^2}\sqrt{2/(4j+3)}.
$$
故两自由矩都为零, 继而全部矩为零. 唯一性来自多项式稠密性, 而非矩上界本身. 这给出 $g=0$ 和原稿 67-70 行结论. 不能把 $A_j/c$ 当作单步下界: 偶支 $c=3$ 时 $u_2=6,u_3=63$, $3u_4=60\cdot63-40\cdot6$, 即 $u_4=1180<1260=(A_4/c)u_3$.

**替换 173-179, 228-233 行.** 取像列的最高允许次数 $\le N$, $c=3,N=10$ 的两项 $L^2$ 最小残差平方为 $2/732351305655255$ 和 $8/5135148938205$, 均由 (3) 得到. 超指数界和固定系数唯一性分别见 1.3 和 1.2. 高阶窗口见 2.3, 正交化见 3.2. 若仅改两项多项式 $X_j-\alpha X_{j-1}$ 的系数, 两支均有第一端残差 $2j-2(j-1)\alpha$, 其消失等价于 $\alpha=j/(j-1)$, 另一端由奇偶性自动满足. 故在 $\mathcal H_c^2$ 中不存在保持该形式的非零系数扰动. Amoment-2 处理的是另一问题, 即形式像族在抽象空间中的稳定性.

## OverviewA-2 · 第三阶综述的尺度, 最小支与带源递推

[原稿 SL_h3_research_summary.tex](../../docs/SL_h3_research_summary.tex). 保留 37-47 行的目标和等距归约, 53-63 行的偶支系数与矩界, 114-146 行路线 B 的低阶结论. 以下替换 23-28, 64-112, 148-179 行的结构及数值主张, 同步修正 184-211 行经验与后续问题, 220-221 行的收缩说法. 齐次部分的依据另见[三阶递推稿 51-244 行](../../docs/SL_third_order_recurrence_theory.tex#L51). 此处把来自正交性的起始方程与自由齐次系统分开.

### 7.1 两支的原方程与尺度

设 $w\in\mathcal H_c^1$, 仍写 $\mu_k=\int_I wx^k$, $M_k=q_c(w,x^k)$. 固定一支并记
$$
\nu_j=\mu_{2j+\epsilon},\qquad D_\epsilon^*=w(1)+(-1)^\epsilon w(-1).
$$
$D_0^*,D_1^*$ 即原稿的 $D,S$. 分部积分得
$$
M_{k_0}=c\nu_0,\qquad
M_{k_j}=c\nu_j-D_j\nu_{j-1}+2jD_\epsilon^*\quad(j\ge1).
\tag{5}
$$
的确, 导数积分的端点项为 $k_jD_\epsilon^*$, 型中的迹项再减去 $\epsilon D_\epsilon^*$. 又由积分 $[wx^{k_j+1}]_{-1}^1$ 有
$$
|(k_j+1)\nu_j-D_\epsilon^*|
\le\|w'\|_{L^2}\sqrt{2/(2k_j+3)}.
$$
若 $w$ 与所有像列型正交, 则 $\nu_0=0$, 且将 (5) 代入 (4) 得
$$
c^2\nu_j=P_j\nu_{j-1}-Q_j\nu_{j-2}+R_j\nu_{j-3}+T_jD_\epsilon^*
\quad(j\ge2),
\tag{6}
$$
其中 $j=2$ 时整项 $R_j\nu_{j-3}$ 略去,
$$
\begin{aligned}
P_j&=c(A_j+D_j),& Q_j&=A_jD_{j-1}+cB_j,\\
R_j&=B_jD_{j-2},& T_j&=2(j-1)A_j-2(j-2)B_j-2jc\\
&&&=4j(4j+2\epsilon-5).
\end{aligned}
$$
故偶支源系数为 $4j(4j-5)$, 奇支为 $4j(4j-3)$. 正交问题只有 $\nu_1,D_\epsilon^*$ 两个待定量. 单独考察齐次三阶方程时, 则去掉源项, 从 $j=3$ 起算, 前三项自由.

记 $\sigma=\epsilon-1/2$, $F_j=(2j+\epsilon)!/c^j$. 正确的尺度为
$$
z_j=\frac{(c/4)^j}{(j!)^2}\nu_j=H_j y_j,\qquad
H_j=\frac{(2j+\epsilon)!}{4^j(j!)^2},\qquad y_j=\frac{\nu_j}{F_j}.
$$
自由齐次方程在 $z$ 尺度上的系数为
$$
(a_1,a_2,a_3)=
\left(\frac{P_j}{4cj^2},-\frac{Q_j}{16j^2(j-1)^2},
\frac{cR_j}{64j^2(j-1)^2(j-2)^2}\right)
\longrightarrow(2,-1,0).
$$
在 $y$ 尺度上, 令 $\nabla y_j=y_j-y_{j-1}$,
$$
\theta_j=\frac{cj}{(j-1)D_j}=\frac{c}{2(j-1)(2j+2\epsilon-1)},\qquad
a_j^*=\frac j{F_j}\quad(j\ge1),
$$
其中 $\theta_j$ 从 $j=2$ 起定义. 由 $F_j/F_{j-1}=D_j/c$, $B_j=jD_{j-1}/(j-1)$, 代入齐次式的三个系数依次为 $2+\theta_j,-1-2\theta_j,\theta_j$. 即
$$
\nabla^2 y_j=\theta_j\nabla^2 y_{j-1}\quad(j\ge3),\qquad
a_j^*/a_{j-1}^*=\theta_j\quad(j\ge2).
\tag{7}
$$

### 7.2 乘积解与真正最小支

$H_0=1$, $H_j/H_{j-1}=1+\sigma/j$. 在 (7) 中取仿射解得到
$$
E_j^-=H_j=\prod_{i=1}^j(1+\sigma/i),\qquad
E_j^+=H_j\frac{j+\sigma+1}{\sigma+1}
=\prod_{i=1}^j(1+(\sigma+1)/i).
$$
它们是 $z$ 尺度上从 $j=3$ 起的齐次解. 比值 $e_j^\pm=E_j^\pm/E_{j-1}^\pm$ 是随指标变化的精确轨迹: 若相应分母不为零, 比值映射为
$$
\rho_j=\mathscr F_j(\rho_{j-1},\rho_{j-2}),\qquad
\mathscr F_j(x,y)=a_1+a_2/x+a_3/(xy).
\tag{8}
$$
不是把同一常数代入两个位置所得的不动点.

令 $\Phi_j=\sum_{i=j+2}^\infty(i-j-1)a_i^*$. 因 $\theta_i=O_c(i^{-2})$, $\sum i a_i^*$ 收敛, 故 $\Phi_j>0$ 且趋零. 直接相减得 $\nabla\Phi_j=-\sum_{i\ge j+1}a_i^*$ ($j\ge1$), $\nabla^2\Phi_j=a_j^*$ ($j\ge2$). (7) 给出全部解
$$
z_j=H_j(A+Bj+C\Phi_j).
$$
事实上二阶差分先唯一确定 $C$, 相减后只剩仿射项. 因而
$$
h_j^*=\frac{H_j\Phi_j}{\Phi_0}
$$
是唯一满足 $h_0^*=1$ 的最小解: 与任一线性无关解的比值最终有定义且趋零, 因后者除以 $H_j$ 后有非零仿射部分. 这同时证明最小支的零项必非零. 取终端 $z_N=1,z_{N+1}=z_{N+2}=0$ ($N\ge2$) 反推时, 将 $\Phi_j$ 截至 $N+2$ 得 $\Phi_j^{(N)}$, 有 $z_j=H_j\Phi_j^{(N)}/(H_N a_{N+2}^*)$ ($0\le j\le N+2$), 由二阶差分及终端值即可核对, $R_j>0$ ($j\ge3$) 保证唯一. 再除以 $z_0$ 即逐指标趋于 $h^*$.

原稿 99-101 行两对数值撤回. 在 $z$ 尺度上最小解必有 $0<h_1^*/h_0^*<H_1$, 偶支 $H_1=1/2$, 奇支 $H_1=3/2$. 原报数值远超此界. 仅排除这条齐次支还不能消去源项.

### 7.3 盒式推断为何失败

替换 77-98, 106-112 行. 令 $d_j=\rho_j-e_j^+$. 即使旧式 (2) 的 $\Delta$ 为正, 也不能推出整个盒的正向不变性. 取偶支 $j=c=3$, $\alpha=2+5c/12=13/4$, 则 $a_2=-13/16,a_3=3/64$. 代入旧式得
$$
\Delta=\frac{13}{16}\frac{2(2\alpha-1)}{5(2+\alpha)}
+\frac{3}{32}\left(\frac1{(2+\alpha)(1+\alpha)}-\frac4{15}\right)
=\frac{913}{2856}>0.
$$
取齐次起始 $(z_0,z_1,z_2)=(1,2,5/2)$, 则 $d_1=1/2,d_2=0$ 满足两种旧上界 $d_i\le\alpha/i$ 和 $\rho_i\le1+\alpha/i$. 但由 (8)
$$
d_3=\frac{3/64}{5/4}\left(\frac12-\frac1{3/2}\right)=-\frac1{160}.
$$
该反例针对自由齐次盒, 不满足正交初值 $\nu_0=0$. 沿 $e^+$ 在 $(e_{j-1}^+,e_{j-2}^+)$ 处, (8) 的两个偏导为 $-(a_2+a_3/y)/x^2$ 和 $-a_3/(xy^2)$. 由 $a_2=-1-2\sigma/j+O_c(j^{-2})$, $a_3=O_c(j^{-2})$, 分别为 $1-2/j+O_c(j^{-2})$ 和 $O_c(j^{-2})$, 奇偶相同. 该线性化本身不证明盒不变.

### 7.4 带源方程的直接解

对正交初值, 两个待定量可同时排除. 设 $Y_j=M_{k_j}/(cF_j)$. 由 (5) 和正交条件 (4) 有
$$
Y_0=y_0=0,\qquad Y_j=\nabla y_j+\frac{2D_\epsilon^*}{c}a_j^*\quad(j\ge1),
\qquad
\nabla Y_j=\theta_j\nabla Y_{j-1}\quad(j\ge2).
$$
末式用 $A_j/D_j=1+\theta_j$ 和 $cB_j/(D_j D_{j-1})=\theta_j$, 特别包含 $j=2$. 因 $Y_1=(\nu_1+2D_\epsilon^*/c)a_1^*$, 先求和得到 $Y_j=(\nu_1+2D_\epsilon^*/c)\sum_{i=1}^j a_i^*$, 再求和得
$$
y_j=\nu_1\sum_{i=1}^j(j-i+1)a_i^*
+\frac{2D_\epsilon^*}{c}\sum_{i=1}^j(j-i)a_i^*.
\tag{9}
$$
由 $L^2$ 矩界及 $F_j\to\infty$ 有 $y_j\to0$. 将 (9) 除以 $j$ 取极限, 两个和除以 $j$ 后都趋于 $\sum_{i\ge1}a_i^*>0$, 故 $\nu_1+2D_\epsilon^*/c=0$. 回代得 $y_j=\nu_1\sum_{i=1}^j a_i^*$, 再取极限得 $\nu_1=D_\epsilon^*=0$. 所以两支全部普通矩为零, $w=0$. 这也闭合了本模型的带源路线 A, 不需要盒不变性或一般非齐次递推的渐近定理.

### 7.5 实际两条基本轨迹的偏差

原稿中的偏差观察可在明确初值后证明. 取 (9) 中 $\nu_1$ 和 $2D_\epsilon^*/c$ 的两个系数, 分别乘 $H_j$ 得 $z$ 尺度的两条轨迹. 对 $t=0,1$ 分别令 $b_i=a_{i-t}^*$ ($i\ge1+t$), 其余为零. 则轨迹统一为
$$
Z_j=H_j\sum_{i=1}^j(j-i+1)b_i .
$$
只在 $j\ge2+t$ 取 $\rho_j=Z_j/Z_{j-1}$. 记
$$
V_j=\sum_{i=1}^{j-1}(j-i)b_i,\qquad
B_j^*=\sum_{i=1}^j b_i,\qquad N_j=\sum_{i=1}^j(i+\sigma)b_i .
$$
直接相除给出
$$
j d_j=\frac{N_j}{V_j}>0,\qquad
d_j\sim\frac{\sum_{i\ge1}(i+\sigma)b_i}{\sum_{i\ge1} b_i}\,j^{-2}.
$$
这里 $V_j/j\to\sum b_i$, 分子极限有限, 首项常数依赖 $c$, 奇偶性与轨迹.

为证 $j d_j$ 严格递减, 由 $V_{j+1}=V_j+B_j^*$ 只需证
$$
(j+1+\sigma)b_{j+1}V_j<N_jB_j^* .
$$
固定 $1+t\le i\le j-1$, 在右边双和中取 $k+l=j+1+i$, $i+1\le k,l\le j$ 的 $j-i$ 个有序对. 正项的相邻比 $\theta_{k-t}$ 递减, 故 $k<l$ 时 $b_{k+1}/b_k\ge b_l/b_{l-1}$, 固定和时乘积在最外侧最小. 于是
$$
b_k b_l\ge b_{i+1}b_j
=\frac{\theta_{i+1-t}}{\theta_{j+1-t}}b_i b_{j+1}
\ge\frac ji b_i b_{j+1}.
$$
末步由 $(j-t)/(i-t)\ge j/i$ 和 $\theta$ 的另一分母因子递增得到. 这些对中权重 $k+\sigma$ 的平均值为 $(j+1+i)/2+\sigma$, 并且
$$
j\left(\frac{j+1+i}{2}+\sigma\right)>i(j+1+\sigma),
$$
因为差随 $i$ 递减且在 $i=j-1$ 为 $1+\sigma>0$. 对不同 $i$ 的互不相交的对求和即得所需不等式.

于是 $d_j$ 也严格递减. 首个比值 $\rho_{2+t}=(1+\sigma/(2+t))(2+\theta_2)$ 给出
$$
j(\rho_j-1)\le 2+t+2\sigma+(2+t+\sigma)\theta_2
\le\begin{cases}2+5c/12,&\epsilon=0,\\4+7c/20,&\epsilon=1.\end{cases}
$$
因此原来的上界对这两条指定轨迹成立. 一般线性组合的比值不服从线性叠加, (9) 才是处理自由参数相消的依据.

### 7.6 型矩路线与其余保留范围

补正 118-146, 151-161, 184-196 行. 任意测试 $w$ 只满足原式 (3) 的首个等号, 即本文 (4), 不是关于盒的原式 (2). 零值另需正交性. 对奇支也有
$$
M_{2m+1}=(2m+1)\int_I w'x^{2m}+c\mu_{2m+1}-\Delta w=O_{c,w}(\sqrt m)
$$
因为 $\|x^{2m}\|_{L^2}=\sqrt{2/(4m+1)}$, $|\Delta w|\le\sqrt2\|w'\|_{L^2}$. 两支同用 (2), (4) 及 2.2 的正交补证明即得三阶和 $0\le s\le3$ 的稠密性. 旧投影和未指定常数的量级改用 2.4. 撤回按内积复杂度推算递推阶数及任意阶类推: 这里是三项像在同一型内直接取矩, 而 $x^2\notin D(K_c)$, 更高幂域未必允许这样测试.

第 146, 205-211 行按后继结果区分: 独立的成员与稠密窗口为 $0\le s<7/2$ (2.3). [余有限分类 71-102 行](../../docs/SL_cofinite_all_orders.tex#L71) 和[任意保留集定理 1](../../docs/SL_full_window_deletions_and_finite_constraints.md#L26) 也保持原范围. 具体地, 给定 $N\subset\mathcal D$, 两支 $\sum_{j\ge2:\,2j+\epsilon\in N}1/j$ 都发散时, 闭包恰由遗漏的连续中心迹为零刻画: 指标 $0,1,4$ 分别对应 $f(0),f'(0),f''(0)$, 仅当 $s$ 分别严格大于 $1/2,3/2,5/2$ 时计入, 余维为遗漏的这些迹数. 任一支收敛时余维无穷, 该定理未给出闭包内全部元素的描述. 由[同稿推论 3](../../docs/SL_full_window_deletions_and_finite_constraints.md#L215), 有限个连续线性约束下, 逐项筛选在约束空间稠密当且仅当该空间为上述连续迹的某个坐标核交. 这些结论不覆盖一般非坐标约束模型, 也不把投影或线性重组当作逐项筛选.
