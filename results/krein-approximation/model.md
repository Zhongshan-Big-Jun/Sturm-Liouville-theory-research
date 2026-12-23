# 移位 Krein 模型: 范数、谱与多项式坐标

以下三种问题都在第二左定空间量误差或比较基向量. 谱坐标刻画哪些函数属于目标球, 多项式坐标刻画允许使用哪些方向. 这两套坐标之间的范数常数决定了哪些估计可以传递.

## 1. 算子与第二层范数

记 $I=(-1,1)$, $H^j(I)$ 为普通 Sobolev 空间. 复 $L^2(I;dx)$ 的内积对第一变量线性, 不除以区间长度. 对固定 $c>0$ 置

$$
\begin{aligned}
 K_cf&=-f''+cf,\\
 D(K_c)&=\{f\in H^2(I): f'(1)=f'(-1)=(f(1)-f(-1))/2\},\\
 \mathcal H_c^s&=D(K_c^{s/2}),\qquad
 \|f\|_{s,c}=\|K_c^{s/2}f\|_{L^2(I)}\quad(s\ge0).
\end{aligned}
$$

**引理 1.** $K_c$ 自伴, $K_c\ge cI$, 逆紧. 在 $D(K_c)$ 上, $\|\cdot\|_{2,c}$ 与普通 $H^2(I)$ 范数等价. 特别地, $\|f\|_{C^1[-1,1]}\le C_c\|f\|_{2,c}$.

**证明.** 定义域含 $C_c^\infty(I)$, 故稠密. 设 $\Delta f=f(1)-f(-1)$. 边界型为 $[f\overline{g'}-f'\overline g]_{-1}^1$, 在两函数均满足边界条件时为零. 对伴随域中的 $g$, 用紧支测试函数得分布导数 $g''\in L^2(I)$. 扣除 $g''$ 的二次原函数后只剩仿射函数, 故 $g\in H^2(I)$. 令 $f$ 取遍仿射函数, 则 $f(1),f(-1)$ 可分别任取. 边界型为零给出 $g'(1)=g'(-1)=\Delta g/2$. 这就证明了自伴性.

分部积分得

$$
 (K_cf,f)=\|f'\|_2^2-|\Delta f|^2/2+c\|f\|_2^2
 \ge c\|f\|_2^2,
$$

其中 $|\int_I f'|^2\le 2\|f'\|_2^2$. 因此 $K_c$ 有有界逆, $\|f\|_2\le c^{-1}\|K_cf\|_2$, $\|f''\|_2\le2\|K_cf\|_2$. 对一般 $H^2$ 函数, 在原点写带积分余项的一阶 Taylor 公式, 余项及其一阶导数的一致范数均由 $C\|f''\|_2$ 控制. 剩余仿射部分的两个系数由其 $L^2$ 范数控制. 这给出所需的 $H^2$ 和 $C^1$ 上界. 反向估计直接用算子表达式. 有界集经 $K_c^{-1}$ 后在 $H^2$ 中有界, 在 $L^2$ 中相对紧. $\square$

## 2. 归一化模态、单位球与宽度

**引理 2.** 特征值 $c$ 的空间为 $\operatorname{span}\{1,x\}$. 其正交补内的单位本征函数和特征值为

$$
\begin{aligned}
 e_{k\pi}(x)&=\cos(k\pi x),&
 e_{\mu_k}(x)&=\frac{\sin(\mu_k x)}{\|\sin(\mu_k\,\cdot)\|_{L^2(I)}},\\
 \lambda_\omega&=c+\omega^2,&
 k\pi&<\mu_k< k\pi+\pi/2,\quad \tan\mu_k=\mu_k,\quad k\ge1 .
\end{aligned}
$$

等式中整数 $k$ 是分支指标. 用 $\Lambda_1\le\Lambda_2\le\cdots$ 表示按重数排列的全谱, 则
$\Lambda_1=\Lambda_2=c$, $\Lambda_{2k+1}=\lambda_{k\pi}$, $\Lambda_{2k+2}=\lambda_{\mu_k}$.

**证明.** 在特征值 $c$ 处方程为 $f''=0$. 反射保持定义域且与 $K_c$ 交换, 所以各层的奇偶部分正交. 余下的偶解满足 $f'(1)=0$, 奇解满足 $f'(1)=f(1)$. 前者给出正频余弦, 后者给出所列正根: $\tan t-t$ 在每个正切连续区间严格增加, $(0,\pi/2)$ 无正根, 正切为负的区间亦无正根. 两支不相交. 余弦的平方积分为 $1$, 正弦的平方积分为 $1-\sin(2\mu_k)/(2\mu_k)=\mu_k^2/(1+\mu_k^2)$, 因而振幅一致有界. 对紧自伴逆算子用谱定理可知没有遗漏. $\square$

对 $\delta>0$, 记 $K_\delta=\{f\in\mathcal H_c^{2+\delta}:\|f\|_{2+\delta,c}\le1\}$. 在第二层中取 $\phi_\omega=e_\omega/\lambda_\omega$, 再用两个正交归一的仿射向量补齐. 若 $f=f_{\rm aff}+\sum_\omega b_\omega\phi_\omega$, 则

$$
 \|f\|_{2+\delta,c}^2
 =c^\delta\|f_{\rm aff}\|_{2,c}^2+
 \sum_\omega\lambda_\omega^\delta|b_\omega|^2.
$$

这里 $f_{\rm aff}$ 是仿射正交投影, $\omega$ 仅枚举两支正频率. 若右端有限, 谱演算即给出 $f\in\mathcal H_c^{2+\delta}$.

按上述全谱截断至 $m$ 维, 余项在 $K_\delta$ 上的第二层范数至多 $\Lambda_{m+1}^{-\delta/2}$. 这证明嵌入 $\mathcal H_c^{2+\delta}\hookrightarrow\mathcal H_c^2$ 紧. 对任意 $m$ 维子空间 $W$, 在前 $m+1$ 个谱方向中取垂直于 $W$ 的第二层单位向量, 乘以 $\Lambda_{m+1}^{-\delta/2}$ 后属于目标球. 因而 Kolmogorov 宽度恰为

$$
 d_m(K_\delta;\mathcal H_c^2)
 =\inf_{\dim W=m}\ \sup_{f\in K_\delta}
    \operatorname{dist}_{2,c}(f,W)
 =\Lambda_{m+1}^{-\delta/2}.
$$

## 3. 原族的有限初段

令 $p_0=1,p_1=x$, 对 $m\ge2$ 和 $\epsilon=0,1$ 定义

$$
 p_{2m+\epsilon}=x^{2m+\epsilon}
 -\frac{m}{m-1}x^{2m-2+\epsilon}.
$$

记 $E_M$ 为按次数递增的前 $M$ 个成员的复线性包. 有 $E_1=\operatorname{span}\{1\}$, 而对 $M\ge2$,

$$
 E_M=\Pi_{M+1}\cap D(K_c)
$$

其中 $\Pi_l$ 表示次数不超过 $l$ 的多项式. 的确, 偶支在 $1$ 处的导数和奇支在 $1$ 处的导数减去函数值都逐项消去. 各首项次数不同. 两端的导数分别减去割线斜率得到的两个泛函在 $x^2,x^3$ 上给出列 $(2,-2)^{\mathsf T},(2,2)^{\mathsf T}$, 因而在 $\Pi_{M+1}$ 上秩为 $2$. 维数相同即得等式.

更具体地, 两条边界条件等价于 $f''\perp\{1,x\}$, 因为两矩是 $f'(1)-f'(-1)$ 和 $f'(1)+f'(-1)-\Delta f$. 故

$$
 f\longmapsto (f(0),f'(0),f'')
$$

把第二层有界可逆地映到 $\mathbb C^2\oplus\operatorname{span}\{1,x\}^\perp$, 最后一项取 $L^2(I)$ 中的正交补. 逆映射由从零点积分两次并补回初值给出. 有界性来自引理 1 及该积分公式.

## 4. 一个逐项保留支撑的变换

偶、奇支分别用 $\epsilon=0,1$ 标记. 在 $0<x<1$ 上定义

$$
\begin{aligned}
 T_0 f&=\left(\frac{f'}{x^2-1}\right)',&
 T_1 f&=\frac1x\left(\frac{xf'-f}{x^2-1}\right)',\\
 T_\epsilon f&=\frac{f''}{x^2-1}
             -\frac{2(xf'-\epsilon f)}{(x^2-1)^2}.
\end{aligned}
$$

在内区间取弱导数即可. 第二行是展开后的同一公式, 在原点没有 $1/x$ 奇性. 下文只在满足相应奇偶性的函数上使用 $T_\epsilon$.

**引理 3.** 对 $j\ge4$, $j\equiv\epsilon\pmod 2$,

$$
 T_\epsilon p_\epsilon=0,\qquad
 T_\epsilon p_j=(j-\epsilon)(j-3+\epsilon)x^{j-4}.
$$

设 $f\in\mathcal H_c^2$ 属于相应奇偶支, 则

$$
 \|T_\epsilon f\|_{L^2(0,r)}\le C_c(1-r)^{-2}\|f\|_{2,c}
 \quad(0<r<1).
$$

若 $f(0)=f'(0)=0$ 且 $h=T_\epsilon f\in L^2(0,1)$, 则 $\|f\|_{2,c}\le C_c\|h\|_{L^2(0,1)}$. 这些常数与次数、频率无关.

**证明.** $xp_j'-\epsilon p_j=(j-\epsilon)x^{j-2}(x^2-1)$. 代入两支的微分公式即得首式. 内区间上 $1-x^2\ge 1-r$, 用引理 1 即得正向估计. 反方向对定义积分, 奇支先把 $x h$ 从 $0$ 积到 $x$, 即

$$
 \frac{xf'(x)-f(x)}{x^2-1}=\int_0^x t h(t)\,dt
 \quad (\epsilon=1).
$$

偶支则有 $f'(x)/(x^2-1)=\int_0^x h(t)\,dt$. 两式均给出

$$
 f''(x)=(x^2-1)h(x)+2x^{1-\epsilon}\int_0^x t^\epsilon h(t)\,dt .
$$

右端的 $L^2(0,1)$ 范数不超过 $3\|h\|_{L^2(0,1)}$. 利用奇偶性, 再由零初值积分两次即得结论. $\square$

对次数 $u\ge0$, $u\equiv\epsilon\pmod2$, 在单项式上令

$$
 J_\epsilon x^u=\frac{p_{u+4}}{(u+4-\epsilon)(u+1+\epsilon)}.
$$

这是具有零初值的右逆, 在这些单项式的有限线性包上有 $\|J_\epsilon h\|_{2,c}\le C_c\|h\|_{L^2(0,1)}$. 偶次幂的线性包稠密, 因为 $x\mapsto x^2$ 在 $[0,1]$ 上是自同胚, 可对换元后的连续函数用 Weierstrass 定理. 奇次幂的线性包也稠密: 若 $g$ 正交于全部奇次幂, 则 $xg$ 正交于全部偶次幂. 因而 $J_\epsilon$ 可延拓为从 $L^2(0,1)$ 到第二层的有界线性算子.

## 5. 单项式距离

**引理 4.** 设 $S$ 为有限非负整数集, $k$ 为非负整数. 在 $L^2(0,1)$ 中,

$$
 \Delta_k(S)=\operatorname{dist}\bigl(x^k,\operatorname{span}\{x^u:u\in S\}\bigr)
 =\frac1{\sqrt{2k+1}}\prod_{u\in S}\frac{|k-u|}{k+u+1}.
$$

**证明.** 若 $k\in S$, 两边都为零. 否则设 $r=x^k-\sum_{u\in S}a_u x^u$ 为正交残量. 考察有理函数

$$
 F(z)=\frac1{z+k+1}-\sum_{u\in S}\frac{\overline{a_u}}{z+u+1}.
$$

对非负整数 $j$, $F(j)=(x^j,r)$. 分母通分后分子次数至多 $|S|$, 且在 $S$ 上消失. 用 $z=-k-1$ 处留数为 $1$ 确定常数, 得

$$
 F(z)=\frac1{z+k+1}
 \prod_{u\in S}\frac{k-u}{k+u+1}\frac{z-u}{z+u+1}.
$$

代入 $z=k$, 由 $F(k)=\|r\|_2^2$ 得公式. $\square$

若 $h$ 只含 $S\cup\{k\}$ 中的次数且 $k\notin S$, 当 $k$ 次系数非零时以它除 $h$ 即得
$\|h\|_{L^2(0,1)}\ge |[x^k]h|\Delta_k(S)$. 系数为零时不等式也成立. 这是把范数控制转化为缺项限制的关键.
