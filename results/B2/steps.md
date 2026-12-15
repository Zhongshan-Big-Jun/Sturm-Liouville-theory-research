# 固定有限分段常密度的计数与反例

沿用 [B2](README.md) 的假设, 另设 $\rho$ 有 $m$ 个常值段, $T=\int_0^L\sqrt{\rho}$. 计数 $N(\lambda)$ 包含等号. 这一页只作解析论证.

## 提升相角, 包含接口和端点

令 $y(0)=0,y'(0)=1$. 各段的传输矩阵由常系数一阶系统的矩阵指数给出, 因而解关于 $\lambda$ 解析且接口处 $y,y'$ 连续. 向量 $(y',y)$ 从不为零, 取从角 0 开始的连续提升 $\theta=\arg(y'+iy)$. 由初值固定及 Wronskian 求导,
$$
\partial_\lambda \theta(L,\lambda)
=\frac{y'(L)\partial_\lambda y(L)-y(L)\partial_\lambda y'(L)}
{y'(L)^2+y(L)^2}
=\frac{\int_0^L\rho y^2}{y'(L)^2+y(L)^2}>0.
$$
确实, 分子沿空间的导数是 $\rho y^2$, 且初值为 0. 连续提升也可由空间角速度积分给出, 故随参数连续. 在 $\lambda=0$ 时末角是 $\arctan L\in(0,\pi/2)$. Dirichlet 谱为正, 末角穿过每个正整数倍 $\pi$ 就恰计一次, 因此对 $\lambda>0$ 有 $N(\lambda)=\lfloor\theta(L,\lambda)/\pi\rfloor$.

在第 $i$ 段令 $k_i=\sqrt{\lambda\rho_i}$. 将 $(y',y)$ 的第一坐标除以 $k_i$, 取与原角在同一开象限的提升 $\phi$, 在坐标轴上保持原角. 这样即使 $y'=0$ 也没有分支歧义. 段内 $\phi'=k_i$, 每次跨接口同一点的两侧角差绝对值小于 $\pi/2$, 末端与原角仍在相同的半圈或同一轴上. 故
$$
|\phi(L)-\sqrt\lambda\,T|\le(m-1)\pi/2,\qquad
N(\lambda)=\lfloor\phi(L)/\pi\rfloor=\sqrt\lambda\,T/\pi+O(m).
$$
对固定分段, 代入 $\lambda_n$ 得 $\sqrt{\lambda_n}=n\pi/T+O(1)$, $\lambda_n=(n\pi/T)^2+O(n)$, 于是 $r_n-1=O(1/n)$.

## 跳跃确实会改变首项

取 $L=1$, 左右各半, 密度为 1 和 4. 置 $\omega=\sqrt{\lambda}>0$, $t=\omega/2$. 传输给出
$$
y(1)=\big(\sin t\cos(2t)+\tfrac12\cos t\sin(2t)\big)/\omega
=\sin t(3\cos^2 t-1)/\omega .
$$
令 $\alpha=\arccos(1/\sqrt3)\in(0,\pi/3)$. 在每个 $(k\pi,(k+1)\pi]$, $k\ge0$, 依次恰有三个根 $k\pi+\alpha,(k+1)\pi-\alpha,(k+1)\pi$. 零参数解是 $x$, 不计入. 因而沿 $n=3k$, $k\ge1$,
$$
n(r_n-1)\to6\alpha/\pi\ne2,\qquad
\lambda_{3k+1}-((3k+1)\pi/T)^2
=8k\pi(\alpha-\pi/3)+4(\alpha^2-\pi^2/9).
$$
这里 $T=3/2$. 后式有非零线性项, 不能普遍以 $O(1)$ 代替 $O(n)$. [原计算](../../docs/SL_inf_ratio_proof.tex#L102).

## 逼近的拓扑

对一般有界可测密度, 等长网格上的段均值仍落在 $[a,b]$, 并在 $L^1$ 收敛: 段均值算子是 $L^1$ 压缩, 在连续函数上一致收敛, 再用连续函数的 $L^1$ 稠密性. 若 $a<b$, 在相邻的 $(L2^{-j-1},L2^{-j})$, $j\ge0$, 交替取 $a,b$, 则任意有限分段常函数在 0 附近恒定, 本质上确界误差至少 $(b-a)/2$. 既不能宣称 $L^\infty$ 稠密, 也不能把上面的 $O(m)$ 当作一般密度的固定误差.
