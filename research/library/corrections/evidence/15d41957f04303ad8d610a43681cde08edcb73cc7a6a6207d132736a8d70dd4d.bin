# 单阱密度的相邻比值: 第 2 对给出的反例

本页针对 [Hedhly, arXiv:2111.01728](https://arxiv.org/pdf/2111.01728#page=4) 第 2 页单阱定义和第 4 页定理 1 (2.4), 以及 [旧稿](../../docs/SL_inf_ratio_proof.tex#L298) 的转述. 对象是 $-u''=\lambda\rho u$, $0<x<1$, 两端 Dirichlet, 编号从 1 开始. 本页是解析复审材料, 不属于 B2 的 Lean 交付.

## 反例

令
$$
h(x)=\cos(2\pi x)-\tfrac18\cos(4\pi x),\qquad
\rho_s(x)=1+s h(x).
$$
当 $0<s<4/9$ 时 $1/2<\rho_s<3/2$. 因为
$h'=-2\pi\sin(2\pi x)(1-\tfrac12\cos(2\pi x))$,
密度关于中点对称, 且在中点两侧先严格递减后严格递增.

写 $\lambda_j(s)$ 为第 $j$ 个特征值. 在 $s=0$ 附近, 取初值 $u(0)=0,\ u'(0)=1$ 的射击解. 它关于 $(\lambda,s)$ 解析: 在
$u(x)=x-\lambda\int_0^x(x-t)\rho_s(t)u(t)\,dt$
中迭代, 复参数紧集上第 $k$ 阶项由 $M^k x^{2k+1}/(2k+1)!$ 控制, $M=\sup|\lambda\rho_s|$. 在 $s=0$ 时端点函数为 $\sin\sqrt{\lambda}/\sqrt{\lambda}$, 各正根皆简单. 隐函数定理给出局部解析分支. 编号不会跳变: 取 $9\pi^2$ 与 $16\pi^2$ 之间的固定截点, 在从 0 到此截点的紧区间上, 去掉前三根的小邻域后端点函数一致远离零, 小扰动后仍然如此. 正密度下非零 Dirichlet 解由分部积分给出 $\lambda>0$. 故第二、三支仍是第二、三个特征值.

沿第 $j$ 支对方程求导, 在 $s=0$ 乘未扰动特征函数并积分. 两端的函数和参数导数均为零, 分部积分抵消含 $\dot u$ 的两项, 所以
$$
(\log\lambda_j)'(0)=-\frac{\int_0^1 h u_j^2}{\int_0^1 u_j^2}
=-2\int_0^1 h(x)\sin^2(j\pi x)\,dx
=\int_0^1 h(x)\cos(2j\pi x)\,dx .
$$
最后一步用 $\int h=0$. 由余弦正交, 右端在 $j=2,3$ 时分别为 $-1/16,0$. 于是
$$
\log\frac{\lambda_3(s)}{\lambda_2(s)}
=\log(9/4)+s/16+o(s).
$$
对充分小的正 $s$, 该比值严格大于 $9/4$. 这里没有给出整个 $(0,4/9)$ 上的断言.

## 影响范围

停止使用 [单阱交点卡](../../tools/single-well-intersection.md) 的全指标上界和 [综述中相应的闭合判断](../../docs/SL_spectral_topics_summary.tex#L836). 不从这个反例推出首对比值、凹密度或极值谱隙问题的结论. [两块归约](../../tools/gap-n1-reduction.md) 中的配合阅读链接不是该一般比值上界的证明依赖. 固定正密度的极限和全类下确界 1 不依赖此上界.
