# B2 · 下确界是 1, 但没有最小值

[问题地图](../../research_map.md) | [原稿逐项复审](../../reports/reaudit-20261215/B2raw.md) | [Lean 源码](../../research/artifacts/B2-20261215/lean/Main.lean) | [验证范围](../../formal/README.md)

## 定理

设 $L>0$, $0<a\le b$, $\rho$ 在 $(0,L)$ 上 Lebesgue 可测且 $a\le\rho\le b$ 几乎处处成立. 考虑
$$
-u''=\lambda\rho u,\qquad u(0)=u(L)=0.
$$
用实解, $u,u'$ 绝对连续, 方程几乎处处成立. 其全部特征值有唯一的严格升序枚举 $\lambda_1,\lambda_2,\ldots$. 每个固定的 $\rho$ 都满足
$$
r_n(\rho):=\frac{\lambda_{n+1}(\rho)}{\lambda_n(\rho)}>1,\qquad
\lim_{n\to\infty} r_n(\rho)=1 .
$$
因此 $\inf_{\rho,\,n\ge1} r_n(\rho)=1$, 且无一对 $(\rho,n)$ 取到此值. 允许 $a=b$.

## 证明

**谱输入.** 取 $p=1,q=0,w=\rho$. 这里可以选 $\beta=\max(1,b,1/a)$ 满足 [Tilli–Zucco §4, (21)–(22), 定理 4.3(ii)](https://arxiv.org/pdf/1905.02432#page=16) 的界. 在 $H_0^1$ 的能量内积中, 质量型 $\int\rho u v$ 对应的算子由紧嵌入给出, 紧、自伴且正定. 所以其正特征值的倒数经极小极大原理给出全部 Dirichlet 谱. 弱方程的右边可积, 积分恢复上述正则解; 反向由分部积分即得. 非零解满足 $\lambda=\int|u'|^2/\int\rho |u|^2>0$. 分离边界下单重, 也可直接用初值唯一性: 在 $u(0)=0$ 时解由 $u'(0)$ 唯一决定. 参见 [Zettl §2, (2.8) 后](https://math.artsandsciences.baylor.edu/sites/g/files/ecbvkj1786/files/2024-12/Zettl-BAF22.pdf#page=2).

**固定密度.** 写 $D=\pi^{-1}\int_0^L\sqrt{\rho(x)}\,dx>0$. 上述渐近定理给出 $n/\sqrt{\lambda_n}\to D$, 即 $c_n=\lambda_n/n^2\to D^{-2}>0$. 于是
$$
1<r_n(\rho)=\frac{c_{n+1}}{c_n}\left(1+\frac1n\right)^2\longrightarrow 1.
$$
严格不等号来自谱的正性和严格次序. 任意严格升序的穷尽枚举相同: 首项均为最小元, 逐项删去已枚举的有限前缀即可归纳.

**联合取下确界.** 所有比值都大于 1, 而常密度 $\rho=a$ 已有 $r_n=(1+1/n)^2$. 故没有更大的下界, 且不取到. 这一步甚至不需要 Weyl 渐近, 更不要求关于 $\rho$ 一致的误差.

## 形式化边界

[BVE.b2](../../research/artifacts/B2-20261215/lean/Main.lean) 用 $E(0)=\lambda_1$, 将微分方程写成 $u(x)=\int_0^x v$, $v(x)=v(0)-\lambda\int_0^x\rho u$. 唯一外部公理 BVE.regular_growth 提供全部正谱的严格升序枚举及某个正的二次增长系数. 枚举唯一性、比值、下确界和不取到由 Lean 推出. [引文与适用条件](../../research/artifacts/B2-20261215/stage/sources/confirmation.md) 单列.

以下两项是独立的解析材料, 不在此根之内:

- [分段常密度: 相角计数与余项边界](steps.md). 两层反例阻止把比值展开首项一概写成 $2/n$.
- [单阱反例](single-well.md). 撤回旧稿第 298–302 行的全指标推论. 旧表也不给出从第 10 项开始的统一精度保证.

[旧稿](../../docs/SL_inf_ratio_proof.tex) 留作版本对照. 本页不借用旧稿的拓扑省略、数值概括或形状约束推论.
