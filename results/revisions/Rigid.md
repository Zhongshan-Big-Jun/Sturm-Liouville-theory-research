# B4 首隙: 对称线与单阱刚性

解析修订稿, 本稿不作全篇 Lean 声明. 行号指所链 TeX 源稿. 六节分别替换[专题复审](../../reports/reaudit-20261215/Brigid.md)及[综述复审](../../reports/reaudit-20261215/OverviewN.md)涉及的段落. 以下保留范围只指数学内容; 原稿的历史状态, 脚本通过记录及网格精度不作为修订稿的证据. 公式中有限小数作精确有理数.

## Brigid-1 · 小反差对称线的唯一极小点

[原稿](../../docs/SL_gap_n1_symline_proof.tex). 保留 58-92 行的定义和主定理. 先给出六稿共用的界面变分与相位公式, 再对 $1<R\le 3/2$ 证明唯一性. 94-104 行推论与主定理分开使用.

**界面导数与内部临界点 (替换 222-229, 559-570 行的相关推理).** 固定 $R>1$, $m=\sqrt R$, 在 $[0,1]$ 上取可测权 $1\le\rho\le R$ a.e. 考虑 $-y''=\lambda\rho y$, $y(0)=y(1)=0$. 记 $s_k=\sqrt{\lambda_k}$, $y_k'(0)=1$, $n_k=\int_0^1\rho y_k^2$, $\hat y_k=y_k/\sqrt{n_k}$, 并令
$$
D=\lambda_2-\lambda_1,\qquad f=\lambda_2\hat y_2^2-\lambda_1\hat y_1^2.
$$
此 $f$ 与[首隙稿 180-189 行](../../docs/SL_gap_n1_proof.tex#L180)及[全局好根稿 158-164 行](../../docs/SL_gap_n1_global_goodroot_proof.tex#L158)中的结构函数相反.

先说明所用的连续性和编号. 对 $s>0$ 取初值 $y(0)=0,y'(0)=1$, 令 $\theta=\arg(y'+i s y)$ 自 $0$ 连续提升. 初值唯一性保证向量不为零. 有
$$
\theta'=s H(x,\theta),\qquad H(x,t)=\cos^2t+\rho(x)\sin^2t.
$$
由 $1\le H\le R$ 及 $H$ 对 $t$ 一致 Lipschitz, $\theta(1)$ 在 $s\downarrow0$ 时趋于 $0$, 在 $s\to\infty$ 时趋于无穷, 且随 $s$ 严格递增: 对 $s'>s$ 两角之差满足 $d'=p(x)d+(s'-s)H(x,\theta_s)$ a.e., $d(0)=0$, 其中 $p$ 为 $H$ 对角的有界差商乘 $s'$ (角相等处可置零), 用积分因子即得 $d(x)>0$ 于 $x>0$. 各初值方程写成积分方程, 由 Gronwall 不等式, 在有界 $s$ 区间上角和 $(y,y')$ 对 $s$ 及权的 $L^1$ 变化一致连续 (系数差的积分由常数乘 $|\Delta s|+\|\Delta\rho\|_1$ 控制). 因此 $\theta(1)=k\pi$ 的唯一根 $s_k$ 按大小编号, 对权连续 (用根左右两点夹逼), $y_k,y_k'$ 一致连续地依赖权. 特征值皆正, 由分部积分即知; 各模态由初斜率唯一确定, 内部恰有 $k-1$ 个简单零点.

取同一指标的新旧解 $(\lambda_{\varepsilon},y_{\varepsilon}),(\lambda,y)$, 权为 $\rho_{\varepsilon},\rho$. 采用相同的初斜率, 将方程交叉相乘再分部积分得
$$
(\lambda_{\varepsilon}-\lambda)\int_0^1\rho y_{\varepsilon} y
=-\lambda_{\varepsilon}\int_0^1(\rho_{\varepsilon}-\rho)y_{\varepsilon} y.
$$
跳点 $t$ 左右值为 $c_-,c_+$, 右移有向距离 $\varepsilon$ 时右端积分因子为 $(c_--c_+)\int_t^{t+\varepsilon}y_{\varepsilon} y$. 除以 $\varepsilon$ 取极限, 得 $\partial_t\lambda_k=-(c_--c_+)\lambda_k\hat y_k(t)^2$. 同式对 $\rho_{\varepsilon}=\rho+\varepsilon\eta$ (有界可行方向, 允许单侧) 给出 $\delta D=-\int f\eta$. 对闭三角形 $\Omega=\{0\le a\le b\le1\}$ 上的阱 $\rho_{a,b}$ (中间 $(a,b)$ 为 $1$, 两侧为 $R$, 忽略端点) 在内部有连续偏导
$$
D_a=-(R-1)f(a),\qquad D_b=(R-1)f(b).
$$

令 $z_0$ 为 $y_2$ 唯一内零点, $g=\hat y_2/\hat y_1$. 由初斜率, $y_1>0$ 于内部, $y_2$ 在 $z_0$ 前正后负. Wronskian $\mathcal W=\hat y_1\hat y_2'-\hat y_1'\hat y_2$ 满足
$$
\mathcal W(0)=\mathcal W(1)=0,\qquad
\mathcal W'=-D\rho\hat y_1\hat y_2.
$$
从两端积分得 $\mathcal W<0$ 于内部, 故 $g'=\mathcal W/\hat y_1^2<0$. 因 $f/\hat y_1^2=\lambda_2g^2-\lambda_1$, $f$ 的内零点至多两个, 而 $f(z_0)=-\lambda_1\hat y_1(z_0)^2<0$, 负区为包含 $z_0$ 的区间. 若 $0<a<b<1$ 且 $f(a)=f(b)=0$, 则
$$
g(a)=s_1/s_2,\qquad g(b)=-s_1/s_2,\qquad a<z_0<b.
$$
此时 $f>0$ 恰在 $(0,a)\cup(b,1)$, $f<0$ 恰在 $(a,b)$. 故阱族内部临界点恰为符号自洽好根 (两残差为零且 $y_2/y_1$ 在 $a,b$ 分别正, 负). 此推导对每个内部临界点成立, 不预设全局最优性.

**相位与降维 (替换 133-173, 259-281 行, 补 174-244 行).** 记 $h=\tilde q=1/m$, 定义连续角
$$
\beta(x)=\arg(\cos x+i h\sin x),\qquad
\beta(0)=0,\quad \beta(x+\pi)=\beta(x)+\pi,\quad
\beta'(x)=h/\Phi(x),\qquad \Phi(x)=\cos^2x+h^2\sin^2x.
$$
反射给 $\beta(\pi-x)=\pi-\beta(x)$. 对称线 $a=v,\ b=1-v,\ 0<v<1/2$ 上, 反射保持特征直线, 由零点数第一模态偶, 第二模态奇. 令 $c=(1-2v)/(2mv)>0$, $\alpha_k=ms_kv$. 左侧界面处 $\theta=\beta(\alpha_k)$, 此后至中点转过 $c\alpha_k$. 因此
$$
\beta(\alpha_k)+c\alpha_k=k\pi/2\quad(k=1,2).
$$
等价地, 在 $0<x<\pi/2$ 的偶支和 $0<x<\pi$ 的奇支, 分别用下列匹配式, 并取上述相角指定的根:
$$
L_1(x)=\cos x\cos(cx)-h\sin x\sin(cx)=0,\qquad
L_2(x)=h\sin x\cos(cx)+\cos x\sin(cx)=0.
$$
相角严格递增, 故每个指定相角只有一个根, 不取后续周期的根. 原来的 $E=\pi/2-\beta$, $O=\pi-\beta$ 在各自分支使用. 隐式微分给
$$
\alpha_k'=-\frac{\alpha_k\Phi(\alpha_k)}{h+c\Phi(\alpha_k)}.
$$
$\alpha_2$ 在 $c<1,c=1,c>1$ 时依次大于, 等于, 小于 $\pi/2$. 当 $c=1$ 时 $\alpha_2=c\alpha_2=\pi/2$, 两个正切均无定义. 此时直接用相角方程.

令 $M(x;c)=x^2\sin^2x/(h+c\Phi(x))$, $M_k=M(\alpha_k;c)$, $F=\widetilde F_e=M_1-M_2$. 在 $c=1/2$, 由偶支 $h\tan\alpha_1=\cot(\alpha_1/2)$ 得 $\cos\alpha_1=h/(1+h)$, 反射给 $\alpha_2=\pi-\alpha_1$. 因而 $\gamma=\pi-\alpha_2$ 严格递增, $\gamma\le\gamma_0(h):=\arccos(h/(1+h))$ 当且仅当 $c\le1/2$. 对 $1/2\le c<1$, $\beta(\gamma)=c(\pi-\gamma)$, 故 $\beta(\gamma)+c\gamma=c\pi\ge\pi/2$ 即 $\gamma\ge\alpha_1$. $M$ 在 $(0,\pi/2]$ 严格递增 (分子严格递增, 分母不增), 从而
$$
M_2=((\pi-\gamma)/\gamma)^2 M(\gamma;c)> M_1.
$$
对 $c\ge1$, 直接用 $\alpha_1<\alpha_2\le\pi/2$. 故 $F<0$ 于 $[1/2,\infty)$, 包括双极点.

由 $v=h/(2(c+h))$, $s_k=2(c+h)\alpha_k$, $1-\Phi=(1-h^2)\sin^2 x$ 得 $(s_k^2)'_c=8(c+h)h(1-h^2)M_k$. 反射给 $f(v)=f(1-v)=S_R(v)$, 沿线 $D_v=-2(R-1)S_R$. 于是
$$
D_c=-8(c+h)h(1-h^2)F,\qquad S_R=-8h^2(c+h)^3F.
$$
在 541-547 行, $F$ 在 $D_c$ 中的系数严格为负, 又 $v'(c)=-h/(2(c+h)^2)<0$, 故 $\operatorname{sgn}D_v=\operatorname{sgn}F$. 以上均对每个 $R>1$ 成立.

**小反差三角界与唯一性 (替换 381-421, 478-495, 599-600, 608-618 行).** 保留 294-379 行的对数导数分解和 P1. 具体地, $G_k=(\log M_k)'_c$, $x=\alpha_k$, $d=h+c\Phi(x)$ 时
$$
G_k=-\frac{\Phi(x)(3+2x\cot x)}d
-\frac{2cx\Phi(x)(1-h^2)\sin x\cos x}{d^2}.
$$
这里用了 $d'=\Phi(x)+c\Phi'(x)\alpha_k'$, $\Phi'(x)=-2(1-h^2)\sin x\cos x$. 在 $0<c<1/2$, $h\ge q_0=\sqrt{2/3}$ 下, 由 $h/\Phi(\alpha_1)\le1/h$ 及 $\cot\alpha_1>0$, $G_1\le-3/(1/q_0+1/2)<-4/3$; $G_2=-\Phi(\gamma)W_0(\gamma)/(h+c\Phi(\gamma))+P$, 其中 $P\ge0$, $W_0(\gamma)=3-2(\pi-\gamma)\cot\gamma$. 由 $W_0'=2\cot\gamma+2(\pi-\gamma)\csc^2\gamma>0$ 和 $\gamma\le\Gamma=\gamma_0(q_0)$, 只需估计 $W_0(\Gamma)$.

正文和附录一律采用[修正的有理比较](../ERRATA.md#L25), 不取 $22/7$ 作 $\pi$ 下界. 也可直接给出更短的证明: $4/5<q_0<5/6$, 故
$$
\cos\Gamma>4/9>\cos(3\pi/8)=\sqrt{2-\sqrt2}/2,\qquad
\cot^2\Gamma=\frac{2/3}{1+2q_0}>\frac14.
$$
由 $\sin(\pi/12)<\pi/12$ 得 $\pi>3(\sqrt6-\sqrt2)>31/10$ (平方并用 $\sqrt3<17321/10000$). 于是
$$
W_0(\Gamma)<3-5\pi/8<17/16<16/15<4q_0/3.
$$
若 $W_0\le0$ 则 $G_2\ge0$; 若 $W_0>0$ 则 $G_2\ge-W_0/h>-4/3$. 这证明 P2.

因此 $F\ge0$ 时 $F'=F G_1+M_2(G_1-G_2)<0$. 当 $c\downarrow0$, $\alpha_k\to k\pi/2$, 故 $F(0^+)=\pi^2/(4h)>0$. 这与 $F(1/2)<0$ 保证存在零点. 零集是 $(0,1/2)$ 内紧集, 各零点处导数严格负, 因而孤立且左正右负. 紧性给出有限性; 若不唯一, 取相邻两零点, 中间无零点却既负又正, 矛盾. 这也补齐 459-475 行所用的符号判断. 保留 498-555 行的端点与结论: 当 $c\to\infty$, $\alpha_k\to0$, $c\alpha_k\to k\pi/2$; 当 $c\downarrow0$, $s_k\to hk\pi$. 故
$$
D(0^+)=3\pi^2,\qquad D(1/2^-)=3\pi^2/R,\qquad
v^*=v(c^*)\in(1/(m+2),1/2).
$$
$D$ 在 $v^*$ 之前严格递减, 之后严格递增, $v^*$ 是唯一临界点及 $S_R$ 的唯一零点, $D(v^*)<3\pi^2/R$. 本节在 P1, P2 的固定常数估计中使用了反差限制. 622-655 行网格不作全域断言; 641-645 行端点导数见 OverviewN-2.

**INF 推论 (替换 47-49, 94-104, 558-585 行, 同步 657-663 行).** 对给定 $R>1$, 所需输入是 (i) O1-INF: 盒类下确界等于 $\min_{\Omega}D(a,b)$; (ii) O3b 的非退化两块下界; (iii) 该反差的好根刚性与对称线唯一极小点结论. 下证前两项中实际用到的部分, 以明确依赖范围.

1. [O1-INF, 首隙稿 120-200 行](../../docs/SL_gap_n1_proof.tex#L120). 至多 $N$ 跳的阶梯权是有序跳点和 $N+1$ 个高度的紧参数集在 $L^1$ 中的连续像, 故由前述连续性取到最小值. 合并相邻同值段, 略去空段后, 每个真内跳点都能双向移动, 必为 $f$ 的零点, 因而至多两跳. 所以 $N\ge2$ 时最小值均相同. 等分区间上的平均阶梯在 $L^1$ 中逼近任意盒类权 (平均算子不增 $L^1$ 范数, 对连续函数由一致连续性成立, 再用稠密性), 故全盒最小值存在. 对任一盒类极小元, 分别在 $\{f>0\},\{f<0\}$ 上取方向 $(R-\rho)\mathbf1_{\{f>0\}}$, $(1-\rho)\mathbf1_{\{f<0\}}$. 由 $-\int f\eta\ge0$ 得正区 $\rho=R$, 负区 $\rho=1$ a.e. 零集零测而负区为单区间, 这才给出每个极小元的阱结构.
2. [O3b 下界, 首隙稿 221-259 行](../../docs/SL_gap_n1_proof.tex#L221). 边界 $a=b$ (含 $(0,0),(1,1)$) 为常 $R$, 隙为 $3\pi^2/R$; $(0,1)$ 为常 $1$, 隙为 $3\pi^2$. 其余只有 $a=0,\ 0<b<1$ 或 $b=1,\ 0<a<1$. 反射后低密度段在左, 长 $0<t<1$. 以 $y'+i ms y$ 的连续角匹配, 低段末角为 $\vartheta(st)$, $\vartheta(x)=\arg(\cos x+i m\sin x)$ 自零提升; 高段再转 $ms(1-t)$. 因两种相角穿过实轴的次数相同, $x_k=s_kt$ 满足 $\vartheta(x_k)+d x_k=k\pi$, $d=m(1-t)/t$. 有 $\vartheta'=m/(\cos^2 x+m^2\sin^2 x)\le m$, 除孤立点外严格. 分别在 $[0,x_1],[x_1,x_2]$ 积分, 得 $x_1,x_2-x_1>\pi/(m+d)$. 因 $t=m/(m+d)$, $D=(x_2-x_1)(x_2+x_1)/t^2>3\pi^2/R$.

所以在 (iii) 下, 任一极小点必为内点, 由界面导数与 Wronskian 为好根, 由刚性在对称线上, 只能是 $(v^*,1-v^*)$. 反之该点由对称性及 $S_R(v^*)=0$ 确为内部临界点. 因此
$$
I(R)=\inf_{1\le\rho\le R\ {\rm a.e.}}D(\rho)=D(v^*,1-v^*)<3\pi^2/R.
$$
此处 $1<R\le3/2$ 用本节对称线结论与 Brigid-4 的刚性; 一般 $R>1$ 须换用 Brigid-2 和 Brigid-3 的相应结论. 没有用大反差极限定理 A 推出有限 $R$ 结论.

## Brigid-2 · 全反差对称线与角点极限

[原稿](../../docs/SL_gap_n1_symline_allR_proof.tex). 保留 109-117 行主定理, 即对每个 $R>1$, $F=\widetilde F_e$ 在 $(0,1/2)$ 恰有一个零点 $c^*\in(0,c_0(h))$, 先正后负. 此处 $h=\tilde q$, $\rho(h,\gamma)$ 专指原稿张力比, 不表示弦密度.

**分支和单调区 (替换 36-38, 79-94, 191-209 行).** 用 Brigid-1 的无除法匹配式, $\alpha_k$ 解 $\beta(\alpha_k)+c\alpha_k=k\pi/2$, 导数在 $c=1$ 也成立. 仅 $0<c<1$ 时 $\alpha_2>\pi/2$, $0<\gamma=\pi-\alpha_2<\pi/2$; 仅 $0<c\le1/2$ 时 $0<\gamma\le\gamma_0(h)$. 保留 96-105 行降维式. 小反差 P1 的固定负界也不能照搬: 固定 $0<c<1/2$, $h\downarrow0$, 由 $\cot\alpha_1=h\tan(c\alpha_1)=O(h)$ 知 $\Phi(\alpha_1)=O(h^2)$; 对数导数两项均为 $O(h)$, $G_1\to0$. 改用 177-189 行的
$$
G_1\le-6h/(2+h)<0,\qquad W_0(\gamma)=3-2(\pi-\gamma)\cot\gamma.
$$
$W_0$ 严格递增, 其零点 $\gamma_*=\gamma_0^*$ 满足 $\tan\gamma_*=2(\pi-\gamma_*)/3$. 下证 $\gamma_*<0.97<\pi/3<\gamma_0(h)$. 故 $c_0(h)=\arctan(h\tan\gamma_*)/(\pi-\gamma_*)\in(0,1/2)$. 在 $0<c<c_0(h)$, $W_0<0$ 给 $G_2>0$, 因而 $F'=M_1G_1-M_2G_2<0$. 只须在 $[c_0(h),1/2]$ 证 $F<0$, 就可从 $F(0^+)>0$ 得唯一零点, 无需对不相邻的零点作穿越推断.

**张力比 (替换 44-54, 155-156, 247-253, 299-308 行; 保留 135-163 行的等价式和 310-375 行正文 P2 及链式界).** 对较大范围 $\gamma_*\le\gamma<\pi/2$, 记
$$
a_0=\pi/2,\quad p=a_0^2,\quad y=\pi-\gamma,\quad t=\tan\gamma,\quad
u=\arctan(ht),\quad c=u/y,\quad A=\alpha_1(c),
$$
$$
s_1=\sin A,\quad s_2=\sin\gamma,\quad
T=y^2-A^2,\qquad \Delta=y^2s_2^2-A^2s_1^2.
$$
本段的 $s_1,s_2$ 沿用原稿 42 行的局部正弦记号. 因 $0<u<\pi/2$, $c<1$ 且 $\alpha_2=y$. 函数 $y\sin\gamma$ 的导数符号是 $y-\tan\gamma$ 的符号, 先正后负. 其左端值 $2y_0^2/\sqrt{9+4y_0^2}>1.779>\pi/2$ ($y_0=\pi-\gamma_*$, 见下方 C2), 右端延拓值为 $\pi/2$. 故开右端的区间上 $y^2s_2^2>p$ 严格成立, $\Delta>y^2s_2^2-p>0$. 对 $F<0$ 通分移项得
$$
F<0\quad\Longleftrightarrow\quad
\rho(h,\gamma)=\frac{c}{h+c}\frac{(1-h^2)s_1^2s_2^2 T}{\Delta}<1.
$$
P1 只用 $u<\tan u=ht$, 得 $c/(h+c)=u/(hy+u)<t/(y+t)$. 不要求 $c<1/2$, 也不对 $ht$ 再取正切. P2 应为
$$
\frac{(1-h^2)s_1^2s_2^2 T}{\Delta}\le\frac{s_2^2(y^2-p)}{y^2s_2^2-p}.
$$
约去两侧的 $s_2^2$ 后, 交叉相乘所得右减左为
$$
\begin{aligned}
E&=(y^2-p)\Delta-(1-h^2)s_1^2T(y^2s_2^2-p)\\
&\ge y^2\big[\cos^2\gamma(p-A^2)+\cos^2 A(y^2s_2^2-p)
 +\cos^2 A\, A^2\cos^2\gamma\big]\ge0.
\end{aligned}
$$
第一处不等号是去掉 $h^2s_1^2T(y^2s_2^2-p)$ 后展开. 所以
$$
\rho\le\rho_0(\gamma):=\frac{t}{y+t}\frac{s_2^2(y^2-p)}{y^2s_2^2-p}.
$$
固定 $\gamma$ 令 $h\downarrow0$, 则 $c\sim ht/y$, $\cot A=h\tan(cA)\to0$, P2 趋于等号, $\rho\to\rho_0$. 原摘要只在左边漏去 $s_2^2$, 取 $\gamma=\pi/3$ 时所印左边与右边之比趋于 $4/3$, 该版撤回.

**一维界及证书 (保留 377-462, 473-493 行; 补 221-245, 517-593 行, 替换 595-603 行).** 通分知
$$
1-\rho_0=\frac{G(w)}{(y+t)(y^2s_2^2-p)},\qquad
G(w)=y^3\cos^2w-py-(p/2)\sin 2w,\quad
w=a_0-\gamma,\quad y=a_0+w.
$$
令 $w_0=a_0-\gamma_*$. 405-424 行给 $G(0)=0$, $G'(0)=p$, $G'(w_0)=-2p\sin^2\gamma_*<0$. 以下列出足以重算整个符号判别的比较. 用 $S_j,C_j$ 表示正弦, 余弦在零点的 $j$ 次 Taylor 截断. 以下包络均由首个遗漏项起的交错余项给出. 由 $\pi/4=\arctan(1/2)+\arctan(1/3)$, 各取 11 次下界, 9 次上界, 得 $223/71<\pi<22/7$.

- C1. 在 $x=0.961$ 取 $S_{13}/C_{10}$ 作 $\tan x$ 上界, 在 $x=0.97$ 取 $S_{11}/C_8$ 作下界, 分母均正. 代入分别 $<1.4315<1.4472$ 和 $>1.4591>1.4546$. 比较余量为
  $$
  2(223/71-0.961)/3-1.4472=3211/532500,\quad
  1.4546-2(22/7-0.97)/3=211/35000.
  $$
  故 $0.961<\gamma_*<0.97$, $L=223/71-0.97<y_0<U=22/7-0.961$.
- C2. $2L^2/\sqrt{9+4U^2}>1623/912>1.779$, 平方即得.
- C3. 由
  $$
  G'''=6\cos^2w+(\pi^2-18y^2)\cos2w+4y(2y^2-9)\cos w\sin w
  $$
  及 $w\le w_0<U-223/142=:V$, $\cos2w\ge1-2V^2>0$, 末项非正或至多 $2U(2U^2-9)$, 得
  $$
  G'''\le6-(7/2)(223/71)^2(1-2V^2)+2U(2U^2-9)<-56/129.
  $$
- C4. $0.5994<L-11/7<w_0<V<0.6115$, 故 $\sin w_0\cos w_0>S_7(1.1988)/2>0.465$, $\cos2w_0>0.252$. 409 行给
  $$
  G''(0)=\pi(3-p)>0,\qquad
  G''(w_0)<6U-12L^2(0.465)-2L^3(0.252)+(22/7)^2/2<-13.
  $$
- C5. 代入 $\tan\gamma_*=2y_0/3$,
  $$
  \frac{4(9+4y_0^2)}{y_0}G(w_0)=16y_0^4-4\pi^2y_0^2-15\pi^2
  >16L^4-(22/7)^2(4U^2+15)>19.
  $$

因此 $G''$ 严格递减过零一次, $G'$ 先增后减, 由两端异号恰有一个零点. $G$ 先增后减, 由端点值知 $G>0$ 于 $(0,w_0]$. 故 $\rho\le\rho_0<1$, 这给出所需的 $F<0$, 主定理得证.

**角点 (替换 465-468, 612-622, 629-633 行的渐近及余量解释).** 当 $w\downarrow0$ 时 $G(w)\sim pw$, $(y+t)(y^2s_2^2-p)\to2a_0$, 故 $1-\rho_0\sim\pi w/4$. 取 $w=\sqrt h$ 即有 $1-\rho\ge1-\rho_0$, 所以任意路径的 $1-\rho\asymp h$ 撤回.

对每个固定 $d>0$ 取 $w=dh$, 令 $u_d=\arctan(1/d)$. 由 $u=u_d+O(h^2)$, $c\to u_d/a_0$, $\tan(a_0-A)=h\tan(cA)$ 知 $a_0-A=h/d+O(h^2)$ (先用 $cA\le ca_0$ 得 $a_0-A=O(h)$). 于是
$$
T=2a_0(d+1/d)h+O(h^2),\quad
\Delta-T=a_0^2(d^{-2}-d^2)h^2+O(h^3).
$$
因 $(1-h^2)s_1^2s_2^2=1+O(h^2)$, $c/(h+c)=1-a_0h/u_d+O(h^2)$, 得
$$
1-\rho=K(d)h+O_d(h^2),\qquad
K(d)=a_0\left(\frac1{u_d}+\frac{d^{-1}-d}{2}\right).
$$
特别 $K(1)=2$, 此方向 $\rho_0-\rho\sim(2-\pi/4)h$. 原网格不证明全方向系数下界, 但可解析给出: 令 $z=2u_d\in(0,\pi)$, 则 $K/a_0=2/z-\cot z$, 导数为 $\csc^2 z-2/z^2$. 由 $\sin z/z$ 从 $1$ 严格减到 $0$ (分子 $z\cos z-\sin z$ 的导数为 $-z\sin z$), 极小点唯一. 取 $\ell=1.3915,\ r=1.3916$, 直接有 $2S_{11}(\ell)^2-\ell^2>0.0001$, $2S_9(r)^2-r^2<-0.00008$, 故极小点在 $(\ell,r)$. 从而
$$
K(d)>\frac{223}{142}\left(\frac2r-\frac{C_8(\ell)}{S_{11}(\ell)}\right)>1.97 .
$$
这只估计固定方向的一阶系数; 余项未作方向一致估计. 612-617 行负的双精度余量也不应记作严格零违例.

**推论 (替换 61-64, 119-131, 495-513 行).** 以上主定理加 Brigid-1 的易区, 降维与端点公式, 对所有 $R>1$ 给出 $v^*=h/(2(c^*+h))$ 为对称线唯一临界点, 先降后升且 $D(v^*)<3\pi^2/R$. 再取 Brigid-3 的全反差刚性, 按 Brigid-1 的 INF 推论用 O1-INF 与非退化 O3b 下界排除边界并分类内点, 才得 $I(R)=D(v^*,1-v^*)$. 对称线标量方程本身只处理阱族的这条线.

## Brigid-3 · 任意反差下好根必对称

[原稿](../../docs/SL_gap_n1_well_rigidity_allR_proof.tex). 保留 65-113 行设置, 125-133 行主定理及 159-194 行的节点和相位范围. 固定 $R>1$, $m=\sqrt R$, $q=m^2-1$, $0<a<b<1$, $s_k=\sqrt{\lambda_k}$, $\tau=s_2/s_1$. 以下 $A_k=ms_ka,\ \psi_k=s_k(b-a),\ B_k=ms_k(1-b)$, 略下标指第一模态. 仅在 $k=1,2$ 时用 $(A_k,\psi_k,B_k)=\tau^{k-1}(A,\psi,B)$. 好根指 $R_1=f(a)=0,\ R_2=f(b)=0$ 且 $y_2/y_1$ 在两点依次为正, 负. 此时第二模态唯一内零点在 $(a,b)$, 由两侧正弦解有 $0<\tau A,\tau B<\pi$.

**全模态的连续相角 (替换 196-252, 270-271, 815-819 行).** 取
$$
W(x)=\sin^2x+m^2\cos^2x,\quad J(x)=\sin^2x/W(x),\quad
\alpha(x)=\arg(\cos x+i\sin x/m)
$$
自 $\alpha(0)=0$ 连续提升. 即 $\alpha(x+\pi)=\alpha(x)+\pi$, $\alpha(\pi-x)=\pi-\alpha(x)$, 且由辐角微分 $\alpha'=m/W>0$, 在正切极点也成立. 由初斜率为 $1$ 的解, 左段末 $y'+isy$ 的辐角为 $\alpha(msa)$, 中段再转 $s(b-a)$. 右端 Dirichlet 解为 $C\sin(ms(1-x))/(ms)$, 所以在 $b$ 处的方向模 $\pi$ 为 $-\alpha(ms(1-b))$. 两向量非零, 方向相同模 $\pi$ 等价于能以某个非零实 $C$ 接合. 故特征方程为
$$
\sin\Theta(s)=0,\qquad
\Theta(s)=\alpha(msa)+s(b-a)+\alpha(ms(1-b)).
$$
$\Theta$ 自零严格递增至无穷, 故 $\Theta(s_k)=k\pi$, 没有模 $\pi$ 歧义. 原正切商仅在所有正切有定义且 $\tan A_k\tan B_k\ne m^2$ 时可用; 不能单用该商确定模态序号.

保留 254-308 行的倍角论证. 具体地, $d(x)=\alpha(2x)-2\alpha(x)$ 在 $0,\pi/2$ 均为零, 且
$$
d'(x)=\frac{2mq\sin^2 x(4\cos^2 x-1)}{W(x)W(2x)}.
$$
$d'$ 在 $(0,\pi/3)$ 为正, 在 $(\pi/3,\pi/2)$ 为负, 因此 $d>0$ 于 $(0,\pi/2)$. 若好根处 $\tau\ge2$, 则 $A,B<\pi/2$, 有 $\Theta(2s_1)>2\Theta(s_1)=2\pi=\Theta(s_2)$, 矛盾. 所以 $1<\tau<2$.

**传输, 范数与两残差 (替换 322-415 行, 补 432-475, 839-843 行).** 任意解的 $(sy,y')$ 在低密度段旋转, 其长度守恒. 对任一斜率归一化 Dirichlet 特征模态 $s=s_k$ 才同时有左右正弦表示, 故
$$
W(A_k)=C_k^2W(B_k),\qquad
m^2s_k^2 y_k(a)^2=W(A_k)J(A_k),\qquad
m^2s_k^2 y_k(b)^2=W(A_k)J(B_k).
$$
$W\ge1$, 所以 $C_k^2=W(A_k)/W(B_k)$ 不需除以 $\sin B_k$. 总有 $y_k(b)^2J(A_k)=y_k(a)^2J(B_k)$, 仅当 $y_k(a)\ne0$ 才写 $y_k(b)^2/y_k(a)^2=J(B_k)/J(A_k)$. 例如 $m=6/5$, $a=10/21$, $b=16/21$, $s=7\pi/4$ 给 $A_2=\pi,\ \psi_2=B_2=\pi/2$, $\Theta(s)=2\pi$, 此时分母为零.

每个常权段上 $E=(y')^2+s^2\rho y^2$ 为常数, 且 $2s^2\rho y^2=E-(yy')'$. 三段的 $E$ 依次为 $1,W(A_k)/m^2,C_k^2$. 因 $yy'$ 在界面连续, 两端为零, 积分即得
$$
\begin{aligned}
2s_k^2 n_k
 &=a+(b-a)\frac{W(A_k)}{m^2}+(1-b)\frac{W(A_k)}{W(B_k)},\\
n_k&=\frac{W(A_k)}{2m^2 s_k^3}
\left(\psi_k+\frac{m A_k}{W(A_k)}+\frac{m B_k}{W(B_k)}\right).
\end{aligned}
$$
这是对所有 $k$ 的范数式, 特别包括总角 $2\pi$. 与原 383-387 行的三变量 $\Phi$ 对应, 本节将总相位另记为 $\Theta$.

对 $k=1,2$ 置 $\Sigma_k=\psi+mA/W(A_k)+mB/W(B_k)$, 则
$$
\frac{n_2}{n_1}=\frac{W(\tau A)}{\tau^2 W(A)}\frac{\Sigma_2}{\Sigma_1}.
$$
在好根处四个外相位均在 $(0,\pi)$, 两端界面值都非零. $R_1=0$ 给 $n_2/n_1=\sin^2(\tau A)/\sin^2 A$. $R_2=0$ 给 $n_2/n_1=W(\tau A)J(\tau B)/(W(A)J(B))$. 因此
$$
\frac{\Sigma_2}{\Sigma_1}=\tau^2r_\tau(A)=\tau^2r_\tau(B),\qquad
r_\tau(x)=\frac{J(\tau x)}{J(x)},\quad 0<x<\pi/\tau.
$$

**左右区排除 (修正 46-53, 504-507, 799-803 行, 保留 477-711 行中其余论证).** 令 $x_m=\pi/(1+\tau)$, $I=(0,x_m]$, $\mathrm{II}=(x_m,\pi/\tau)$. 由
$$
J(x)W(x)W(\tau x)(r_\tau(x)-1)
=m^2\sin((\tau-1)x)\sin((\tau+1)x)
$$
知 $r_\tau>1$ 只在 $(0,x_m)$, 中点为 $1$, 右区小于 $1$. 两个相位不能跨区. 对 $x\in I$, 有 $\sin(\tau x)\ge\sin x$, 仅在 $x_m$ 等号: 若 $\tau x>\pi/2$, 比较的是 $x\le\pi-\tau x<\pi/2$. 于是
$$
1<\tau^2r_\tau(x),\qquad
\frac{W(x)}{W(\tau x)}<\tau^2r_\tau(x)
$$
在中点也都严格. 若两相位在 $I$, $\Sigma_2/\Sigma_1$ 是 $1,W(A)/W(\tau A),W(B)/W(\tau B)$ 按 $\psi,mA/W(A),mB/W(B)$ 作权的平均, 三项都严格小于 $\tau^2r_\tau(A)$, 矛盾.

在右区, $J$ 关于 $\pi/2$ 反射对称且左半严格递增, 右半严格递减, 因 $J'=2m^2\sin x\cos x/W(x)^2$. 任取 $x_m<x<y<\pi/\tau$ 且 $x+y\le\pi$. 则 $x<\pi/2$ 且 $x<y\le\pi-x$, 故 $J(y)\ge J(x)$. 同时 $\pi/2<\tau x<\tau y<\pi$, 故 $J(\tau y)<J(\tau x)$, 从而 $r_\tau(y)<r_\tau(x)$. 这同时证明 541-620 行的递减与危险区比较. 因而右区相异等值对必有 $A+B>\pi$. 但此时 $\alpha(A)+\alpha(B)>\alpha(A)+\alpha(\pi-A)=\pi$, 已与第一模态 $\Theta(s_1)=\pi$, $\psi>0$ 矛盾. 等价地, 原 670-694 行的 $P_\tau=\alpha(\tau\,\cdot)-\tau\alpha$ 之和必须等于 $(2-\tau)\pi$ 又严格小于它. 故好根必有 $A=B$, 即 $a+b=1$.

799-803 行另须区分 $\sin(\tau x)>\sin x$ 与 $\tau\sin(\tau x)>\sin x$. 后者在 $x_m$ 严格, 由连续性还在其右邻域成立, 但在 $\pi/\tau$ 左邻域失败. 左区排除只需 $I$ 上的两个严格界.

**反例与推论 (替换 54-56, 115-120, 310-316, 729-755, 774-781 行).** 一般配置不能去掉节点定位条件. $R=10^4,\ a=0.05,\ b=0.85$ 时
$$
\Theta(s)=\alpha(5s)+4s/5+\alpha(15s),\qquad
\pi/30<s_1<\pi/24,\quad \pi/12<s_2<\pi/10.
$$
事实上 $0<\alpha(x)<x$ 于 $(0,\pi/2)$, 所以 $\Theta(\pi/30)<\pi/6+2\pi/75+\pi/2<\pi$. 而 $\alpha(5\pi/8)=\pi-\alpha(3\pi/8)>\pi-(1+\sqrt2)/100>\pi-\pi/30$, 故 $\Theta(\pi/24)>\pi$. 又 $\Theta(\pi/12)<5\pi/12+\pi/15+5\pi/4<2\pi$, $\Theta(\pi/10)=\pi/2+2\pi/25+3\pi/2>2\pi$. 因而 $2<\tau<3$, 撤回 $4.70$. 对 $\tau\ge2$, 原中间区的右端 $\pi/2$ 已不在 $r_\tau$ 定义域内, 不把区间越界说成递减反例.

由 Brigid-1 的两解积分恒等式及严格递减的归一化商, 每个**阱族内部**临界点都是好根, 所以全在对称线上. 反过来 Brigid-2 的唯一对称临界点由反射使两个残差同为零, 因而也是阱族唯一内部临界点. 此处的临界点是两个界面参数的临界点, 不是任意盒类权的无约束驻点. 对盒类极小元另用 Brigid-1 的 INF 推论及其两项前置; 不从两个极小值相等直接推出极小元分类.

## Brigid-4 · 小反差刚性及单调性阈值

[原稿](../../docs/SL_gap_n1_well_rigidity_R32.tex). 保留 54-102 行的设置, 117-125 行的定理和 149-171 行的节点结论. 此处 $\widetilde W=W=1+q\cos^2 x$, $\widetilde J=J=\sin^2 x/W(x)$, $q=R-1$. 主定理仍是: $1<R\le3/2$ 时任一符号自洽好根满足 $a+b=1$.

**相位和传输 (替换 104-112, 175-182, 210-260, 586-588 行).** $D_a=-(R-1)f(a)$, $D_b=(R-1)f(b)$, 证明见 Brigid-1 的界面变分. 只有在两个内界面满足残差方程时, 才由严格递减的 $g$ 得 $\{f>0\}=(0,a)\cup(b,1)$ 与高密度区 a.e. 一致. 由节点在 $(a,b)$ 和 185-205 行两侧正弦解, 正确相位界是
$$
0<\tau A=ms_2a<\pi,\qquad 0<\tau B=ms_2(1-b)<\pi.
$$
对任意 $s>0$ 及任意解, 中段旋转保持 $s^2y^2+(y')^2$. 对斜率归一化的 Dirichlet 模态, 才可按 241-257 行代入两侧表示得到
$$
W(A_k)=C_k^2 W(B_k),\qquad
y_k(b)^2J(A_k)=y_k(a)^2J(B_k).
$$
第二式对任意非零倍的该模态也成立. $y_k(a)\ne0$ 时可取比值; 在好根处 $k=1,2$ 均满足, 所以 272-306 行残差消元成立, $r_\tau(A)=r_\tau(B)$.

**严格递减及其精确范围 (补 39-45, 127-131, 262-268, 371-432, 476-480, 620-627 行).** 保留 310-368, 434-474 行和 607-615 行 A1-A8 的代数式. 由
$$
\widetilde\Psi(x)=\frac{(1+q)x\cot x}{W(x)},\qquad
(\log r_\tau)'(x)=\frac2x\big(\widetilde\Psi(\tau x)-\widetilde\Psi(x)\big)
$$
可见只需证 $\widetilde\Psi'<0$ 于 $(0,\pi)$. 令 $u=2x$, $N_0=4x-2\sin u$, $N_1=4x\cos^2u+4x\cos u-2\sin u-\sin 2u$. 微分整理得
$$
W^2\sin^2x\,\widetilde\Psi'=-(1+q)(2N_0+qN_1)/8.
$$
$N_0>0$; $0\le q\le1/2$ 时, $2N_0+qN_1$ 在两端的值分别为 $2N_0$ 与
$$
H(x)/2=(4N_0+N_1)/2=h_1(u)
=u(4+\cos^2u+\cos u)-\sin u(5+\cos u).
$$
$\pi<u<2\pi$ 时两项均正, **$u=\pi$ 时 $h_1(\pi)=4\pi>0$**. 对 $0<u<\pi$,
$$
h_1'=(1-\cos u)(5+\cos u)-u\sin u(1+2\cos u)
$$
在 $2\pi/3\le u<\pi$ 为正. 在 $0<u<2\pi/3$, 令 $t=\tan(u/2)$, 则 $h_1'=\sin u\,N(t)/(1+t^2)$, $N=t(6+4t^2)-2(3-t^2)\arctan t$. 因 $N(0)=N'(0)=0$, 且
$$
N''=24t+4\arctan t+4t/(1+t^2)+16t/(1+t^2)^2>0,
$$
故 $h_1'>0$, 配合 $h_1(0)=0$ 得证. 由关于 $q$ 的线性插值, $\widetilde\Psi'<0$ 对每个 $q\in[0,1/2]$ 均成立. 所以对任意 $\tau>1$, $r_\tau$ 在 $(0,\pi/\tau)$ 严格递减. 好根的相位等值迫使 $A=B$, 即 $a+b=1$.

当 $q>1/2$,
$$
\widetilde\Psi(x)=1+\frac{2q-1}{3(1+q)}x^2+O(x^4).
$$
因而对每个固定 $\tau>1$, $(\log r_\tau)'>0$ 在 $0$ 的右邻域成立, 但 $\lim_{x\uparrow\pi/\tau}r_\tau(x)=0$. 阈值只针对上述全区间单调性方法; 非单调性不保证有实际模态构成的离轴好根. 43, 129-130, 533-538 行的首次采样值不作分支出现阈值.

**范数条件和 INF (替换 44-45, 482-525, 539-563, 594-595, 632-641 行).** 此段的 $N_1$ 是 541 行的范数残差, 与上段三角多项式不同. 在 $0<A<\pi/\tau$ 上设 $X=\sin^2(\tau A)/\sin^2 A>0$. 直接由左段正弦解,
$$
R_1=\frac{\sin^2 A}{m^2 n_2}\left(X-\frac{n_2}{n_1}\right).
$$
所以 $R_1=0$ 等价于 $N_1=n_2/n_1-X=0$, 不需特征方程导数. 撤回 $n_2/n_1\le\tau^2X$ 足以推出 $N_1<0$ 的说法, 因为它允许 $n_2/n_1=X$.

在原相位比定义域内还可直接解决离轴符号问题. 设实际前两模态满足 $0<A,B<\pi/\tau$, $A\ne B$ 且 $r_\tau(A)=r_\tau(B)$. 只用该相位范围和模态方程就得到 Brigid-3 的 $\tau<2$. 跨区由 $r_\tau-1$ 的符号排除, 两者同在右区由 $A+B>\pi$ 与第一模态排除, 都未用 $R_1=0$. 因而两者在左区, 三项加权平均给 $\Sigma_2/\Sigma_1<\tau^2r_\tau(A)$. 代回范数式,
$$
\frac{n_2}{n_1}
=\frac{W(\tau A)}{\tau^2 W(A)}\frac{\Sigma_2}{\Sigma_1}
<\frac{W(\tau A)}{W(A)}r_\tau(A)=X.
$$
这才是排除离轴好根所需的严格不等式. 不将它推广到脱离模态约束的任意等值对.

522-524 行所列边界点不符合 94-102 行的好根定义: 端点处两解都为零, 商未定义. 也撤回由近似残差计数多个内部临界点的说法. 对 $1<R\le3/2$, 本节刚性加 Brigid-1 的修正三角界, 对称线定理, O1-INF 与闭三角形边界排除给出 $I(R)=D(v^*,1-v^*)<3\pi^2/R$. 对 $R>3/2$, 另需 Brigid-2 的对称线证明及 Brigid-3 的刚性, 不将小反差对称线定理外推.

**原采样点与真根 (替换 562-563, 628-631 行).** 取 $R=3/2$, 以 Brigid-1 的 $L_1,L_2$ 和 $S_R$ 作有理夹逼. 下表中 $\alpha_k\in10^{-11}[j_k-1,j_k+2]$, 末列是 $S_R(v)$ 的包含区间.

| $v$ | $j_1$ | $j_2$ | $S_R(v)$ |
| --- | ---: | ---: | --- |
| $0.40879841$ | 136620146338 | 258423977095 | $(0.00295102,0.00295105)$ |
| $0.408814075$ | 136623928972 | 258433111755 | $(1.72,1.84)\cdot10^{-7}$ |
| $0.408814077$ | 136623929454 | 258433112921 | $(-2.04,-1.92)\cdot10^{-7}$ |

复算规则如下. 由平方比较取 $h\in[0.81649658092772,0.81649658092773]$, $c=h(1-2v)/(2v)$. 对 $x$ 及 $cx$ (均在 $[0,2.59]$) 用 $S_{23}\le\sin\le S_{25}$, $C_{22}\le\cos\le C_{24}$, 因遗漏项绝对值递减. 具体对区间 $X$ 从 $t_0=1$ 或 $t_1=X$ 起, 递推 $t_{i+2}=-t_i X X/((i+1)(i+2))$, 逐项相加; 取下界多项式的左端, 上界多项式的右端. 所有运算用有理区间, 乘法取四端积最小和最大, 除法只乘正区间的倒数. 先分别以两个端点为 $x$ 代入 $L_k$: 三行两列在左端均 $>10^{-11}$, 右端均 $<-10^{-11}$. 各列的 $\beta(x)+cx$ 分别落在 $(0,\pi)$ 与 $(\pi/2,3\pi/2)$ (第二列 $x>\pi/2$, $cx<\pi/2$), 故夹到指定分支. 再用整段 $X$ 代入 $M$, 以 $-8h^2(c+h)^3(M_1-M_2)$ 得表中界. 由唯一性
$$
0.408814075<v^*<0.408814077.
$$
第一行虽有 $A=B$, 却不是好根.

## OverviewN-2 · 小反差对称线的导数与符号

[原稿](../../docs/SL_gap_n1_symline_summary.tex). 保留 40-42, 50-79 行的小反差目标和推导框架, 取 Brigid-1 的连续匹配式及修正三角界. 这里 $h=\tilde q\in[q_0,1)$, $q_0=\sqrt{2/3}$, $\gamma=\pi-\alpha_2$, $\Gamma=\arccos(q_0/(1+q_0))$, $F=\widetilde F_e$. 64 行的端点值写成 $\pi^2/(4h)$. 77-79 行在 $c=1$ 直接用 $\alpha_1<\alpha_2=\pi/2$ 和 $M$ 在 $(0,\pi/2]$ 严格递增.

**自由角与相位曲线 (替换 85-104, 145-146 行).** 不由二阶导数采样断定整段符号. 将 Brigid-1 中 $G_2$ 的表达式看作 $c,\gamma$ 的函数, 记 $d=h+c\Phi(\gamma)$. 则
$$
G_2=\frac{\Phi(\gamma)}{d^2}
\left[-dW_0(\gamma)+2c(\pi-\gamma)(1-h^2)\sin\gamma\cos\gamma\right].
$$
固定 $c>0$ 让自由角 $\gamma\downarrow0$, $W_0=5-2\pi/\gamma+O(\gamma)\to-\infty$, $G_2\sim 2\pi/((h+c)\gamma)\to+\infty$. 自由域并非处处非负: 令 $h=q_0$, 固定 $\gamma=\Gamma$ 并令 $c\downarrow0$, 则 $G_2\to-\Phi(\Gamma)W_0(\Gamma)/q_0<0$ (由 $\Gamma>\pi/3>\gamma_*$). 但 $G_2>-4/3$ 只用 $0<\gamma\le\Gamma$, 并不需要处处沿相位曲线.

原 92 行的曲线结论 $G_2\ge0$ 在 $0<c\le0.40$ 还可解析看出. 在曲线上 $h\tan\gamma=\tan(c(\pi-\gamma))$. 若 $\gamma\le0.961$, 则 $W_0<0$ 由 Brigid-2 的 C1 得到. 若 $\gamma\ge0.97$, 左边 $>0.816\cdot1.459>1.19$, 右边 $<\tan(0.87)<1.19$, 不可能. 剩下 $0.961<\gamma<0.97$, 记 $y=\pi-\gamma$. 有
$$
1.43<\tan\gamma<1.46,\quad \sin\gamma>0.8,\quad \cos\gamma>0.56,
\quad \tan(0.8)<1.04,\quad \tan(0.873)<1.2.
$$
以上正切比较在相应端点用 $S_{11}/C_8$ 作下界, $S_{13}/C_{10}$ 作上界; 正弦, 余弦分别取 $S_{11}(0.961)$ 和 $C_{10}(0.97)$. 所以 $0.8<cy<0.873$, $c>0.36$, $h<1.2/1.43<0.84$, $W_0<3-2(223/71-0.97)/1.46<0.027$. 因 $d\le1.4$, 括号内大于
$$
-1.4\cdot0.027+2\cdot0.36\cdot2.17\cdot0.29\cdot0.8\cdot0.56>0.
$$
这不依赖原称的网格余量 $0.163$.

**端点值和导数 (替换 108-119, 124-127, 149-153 行).** 在 $c=1/2$ 记 $x=\alpha_1=\arccos(h/(1+h))$, $y=\alpha_2=\pi-x$, $C=\cos x$, $S=\sin x$. 则 $h=C/(1-C)$, $\Phi(x)=\Phi(y)=2C^2/(1-C)$, 所以
$$
M_1=x^2(1-C)^2/C,\quad M_2=y^2(1-C)^2/C,\qquad
G_1=-\frac{2C}{1+C}(3+x/S),\quad G_2=-\frac{2C}{1+C}(3-y/S).
$$
这里 $G_k$ 由 Brigid-1 的对数导数代入, 用 $2\cot x+(1-h^2)SC/(h+\Phi(x)/2)=1/S$. 故值与导数分别为
$$
F(1/2)=\pi(2x-\pi)(1-C)^2/C<0,\qquad
F'(1/2)=-2\pi\frac{(1-C)^3}{S^3}T(x),
$$
$$
T(x)=\pi^2-3x(\pi-x)-3(\pi-2x)\sin x.
$$
$T(\pi/3)=\pi^2/3-\sqrt3\pi/2>0$, $T'(\pi/3)=3\sqrt3-3\pi/2>0$, $T''=6+12\cos x+3(\pi-2x)\sin x>0$ 于 $[\pi/3,\pi/2]$, 所以导数也为负.

特别取 $h=q_0$, $C=\sqrt6-2\in(0.4494,0.45)$, $S>0.89$, $x>1.1$ (因 $C_6(1.1)>0.45$), 得
$$
-G_2>\frac{0.8988}{1.45}\left(3-\frac{22/7-1.1}{0.89}\right)>0.43 .
$$
由连续性, $c<1/2$ 足够接近 $1/2$ 时 $G_2\ge-0.40$ 已失败. 只需用 Brigid-1 的 $G_1<-4/3<G_2$ 和 $W_0(\Gamma)<4q_0/3$. 正确的符号为 $G_1<0$ 且 **$G_1-G_2<0$**, 故 $F'=F G_1+M_2(G_1-G_2)<0$ 在 $F\ge0$ 时成立. 端点异号加相邻零点论证给唯一性, 再由 $\operatorname{sgn}D_v=\operatorname{sgn}F$ 得唯一极小点.

**依赖 (替换 42-44, 168-186 行相关断言).** 原脚本记录不作小反差三角界依据. 有限 $R$ 的盒类 INF 按 Brigid-1 末段组合: 小反差还用 Brigid-4; 全反差另用 Brigid-2 与 Brigid-3. 单有刚性和 $R\to\infty$ 的极限不足以推出一般有限 $R$ 的结果.

## OverviewN-3 · 全反差刚性的相位比较与推论

[原稿](../../docs/SL_gap_n1_well_rigidity_allR_summary.tex). 保留 45-49, 58-76 行的目标与记号, 80-90 行倍角论证及 103-190 行的残差消元和分区证明, 按以下段落改正范围和端点. 结论仍为对每个 $R>1$, 任意符号自洽好根满足 $a+b=1$.

**相位, 传输与范数 (替换 77-79, 96-107, 217-225, 347-351 行).** 记 $A_k=ms_ka,\ B_k=ms_k(1-b),\ \psi_k=s_k(b-a)$, 仅对 $k=1,2$ 取第一模态相位的 $\tau^{k-1}$ 倍. 取 $\alpha=\arg(\cos x+i\sin x/m)$ 的连续提升, $\alpha(0)=0,\ \alpha(x+\pi)=\alpha(x)+\pi$. 如 Brigid-3, 左右 Dirichlet 方向匹配给 $\alpha(A_k)+\psi_k+\alpha(B_k)=k\pi$, 包含正切极点. 86 行反设 $\tau\ge2$ 时实际有 $A,B<\pi/\tau\le\pi/2$, 故倍角差严格为正.

中段旋转保持 $(s_k y_k)^2+(y_k')^2$, 故对斜率归一化的 Dirichlet 模态 $C_k^2=W(A_k)/W(B_k)$, $y_k(b)^2J(A_k)=y_k(a)^2J(B_k)$. 只在 $y_k(a)\ne0$ 时取商. 全区间分部积分给
$$
2n_k=\int_0^1\left(\rho y_k^2+\frac{(y_k')^2}{s_k^2}\right)
=\frac1{s_k^2}\left(a+(b-a)\frac{W(A_k)}{m^2}+(1-b)\frac{W(A_k)}{W(B_k)}\right).
$$
末式用三段常能量, 正是 103-106 行范数式. 交换 $A,B$ 时三变量 $\Phi$ 的括号不变, 前因子由 $W(A)$ 换成 $W(B)$, 反映左端斜率归一化. 两个模态都无需代入正切商. 在好根处, $R_1=R_2=0$ 分别给 $\Sigma_2/\Sigma_1=\tau^2r_\tau(A)$ 和 $\Sigma_2/\Sigma_1=\tau^2r_\tau(B)$, 详见 Brigid-3.

**分区与反射 (替换 126-146, 159-177, 202-216, 242-245, 292-293 行相关推理).** 令 $x_m=x_{\mathrm{mid}}=\pi/(1+\tau)$. 由 121-125 行因式分解, $r_\tau>1$ 于 $(0,x_m)$, $r_\tau(x_m)=1$, $r_\tau<1$ 于 $(x_m,\pi/\tau)$. 对 $0<x<x_m$ 且 $\tau x>\pi/2$, 应为 $x<\pi-\tau x<\pi/2$, 故 $\sin(\tau x)>\sin x$; $\tau x\le\pi/2$ 时直接由单调性得到. 对 $x_m<x<\pi/\tau$ 则 $0<\pi-\tau x<x$. 在 $x_m$ 两正弦相等, 所以 $\tau\sin(\tau x)>\sin x$ 在该点和右邻域仍成立, 到 $\pi/\tau$ 左邻域才可由极限断定失败. 左区含中点的两个严格界由 $r_\tau\ge1$ 和
$$
\tau^2r_\tau(x)\frac{W(\tau x)}{W(x)}
=\left(\frac{\tau\sin(\tau x)}{\sin x}\right)^2\ge\tau^2>1
$$
得到. 因此若两个等值相位均在左区, 加权平均 $\Sigma_2/\Sigma_1$ 的三个顶点都严格小于 $\tau^2r_\tau(A)$, 矛盾. 等值也排除跨区.

对右区 $x_m<x<y<\pi/\tau$ 且 $x+y\le\pi$, $J(y)\ge J(x)$ 而 $J(\tau y)<J(\tau x)$, 故 $r_\tau(y)<r_\tau(x)$, 包括 $y=\pi-x$ 时的严格反射方向. 若右区有相异等值对, 则和必大于 $\pi$, 与第一模态及 $\alpha(\pi-x)=\pi-\alpha(x)$ 冲突. 因此 $A=B$. 大反差时左区也无须单调: Brigid-4 的零点展开给出 $q>1/2$ 时 $r_\tau$ 近零递增, 但 $r_\tau(0^+)=\tau^2>1=r_\tau(x_m)$.

**反例及适用范围 (替换 38, 193-195, 213-216, 272-278, 321-340 行).** $R=10^4,\ a=0.05,\ b=0.85$ 的总相位为 $\Theta(s)=\alpha(5s)+4s/5+\alpha(15s)$. 由 Brigid-3 逐端点比较, $\pi/30<s_1<\pi/24$ 且 $\pi/12<s_2<\pi/10$, 故 $2<\tau<3$, 非 $4.70$. 频率比证明需要外相位范围, 好根的符号条件保证此范围. $\tau\ge2$ 时 $(x_m,\pi/2]$ 不再包含于 $(0,\pi/\tau)$, 不以越界测试判定单调性.

好根分类适用于所有阱族内部临界点, 因 Brigid-1 已由 $D_a=D_b=0$ 推得两个不同内零点, 归一化商严格递减迫使它们分列节点两侧. 盒类极小元另由 O1-INF 的任意极小元结构, 完整边界排除及 Brigid-2 的对称线唯一性确定, 不是单由归约值相等得到.
