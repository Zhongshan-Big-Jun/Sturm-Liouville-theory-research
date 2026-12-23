# 无限删项后的闭包

设 $c>0$, $K_cf=-f''+cf$ 在 $H^2(-1,1)$ 中取边界条件 $f'(\pm1)=(f(1)-f(-1))/2$. 记 $H=D(K_c^{s/2})$, $0\le s<7/2$, 及 $\mathcal D=\{0,1,4,5,\ldots\}$. 令 $p_0=1$, $p_1=x$, $p_{2m+\epsilon}=x^{2m+\epsilon}-\frac m{m-1}x^{2m-2+\epsilon}$, $m\ge2$, $\epsilon=0,1$. 设 $N\subset\mathcal D$, 至少一个奇偶支满足 $\sum_{m\ge2,\,2m+\epsilon\in N}1/m<\infty$.

记 $Y_N$ 为保留族在 $H$ 中的闭线性包. 收敛侧的现有证明构造了无穷多个独立的连续泛函, 因而知道余维无穷. 要识别 $Y_N$ 本身, 还须判断这些泛函是否穷尽全部障碍. 逐列拆成两个单项式会丢失系数之间的比例.

## 通过零化泛函刻画闭包

能否在左定空间的连续对偶中描述所有满足 $\ell(p_j)=0$ $(j\in N)$ 的泛函, 再取它们的核交? 关键是逐列保留相邻幂次之间的系数关系.

一起检验: 奇偶分解后哪些低阶条件仍须保留; 不拆开相邻两次幂能否表示全部零化泛函.

**从一个情形入手.** 先在 $s=2$ 时保留 $1,x$ 及两个奇偶支中的 $m=2^j$, $j\ge1$. 若把每一列拆成两个单项式, 先检验每个单项式是否仍在原定义域中, 再比较这两组零化条件.

### 奇偶分解后哪些低阶条件仍须保留

设 $c>0$, $K_cf=-f''+cf$ 在 $H^2(-1,1)$ 中取边界条件 $f'(\pm1)=(f(1)-f(-1))/2$. 记 $H=D(K_c^{s/2})$, $0\le s<7/2$, 及 $\mathcal D=\{0,1,4,5,\ldots\}$. 令 $p_0=1$, $p_1=x$, $p_{2m+\epsilon}=x^{2m+\epsilon}-\frac m{m-1}x^{2m-2+\epsilon}$, $m\ge2$, $\epsilon=0,1$. 设 $N\subset\mathcal D$, 至少一个奇偶支满足 $\sum_{m\ge2,\,2m+\epsilon\in N}1/m<\infty$. 按反射奇偶性分解连续对偶后, 零化保留列所要求的低阶条件是什么? 在 $s=1/2,3/2,5/2$ 处, 分别检验该迹在 $H$ 上的连续性.

### 不拆开相邻两次幂能否表示全部零化泛函

设 $c>0$, $K_cf=-f''+cf$ 在 $H^2(-1,1)$ 中取边界条件 $f'(\pm1)=(f(1)-f(-1))/2$. 记 $H=D(K_c^{s/2})$, $0\le s<7/2$, 及 $\mathcal D=\{0,1,4,5,\ldots\}$. 令 $p_0=1$, $p_1=x$, $p_{2m+\epsilon}=x^{2m+\epsilon}-\frac m{m-1}x^{2m-2+\epsilon}$, $m\ge2$, $\epsilon=0,1$. 设 $N\subset\mathcal D$, 至少一个奇偶支满足 $\sum_{m\ge2,\,2m+\epsilon\in N}1/m<\infty$. 能否不借助到保留族闭包的正交投影, 直接给出全部 $\ell\in H^*$ 且 $\ell(p_j)=0$ ($j\in N$) 的表示, 连同表示所需的范数条件? 不能预设 $\ell$ 一定由 $L^2$ 函数给出.

## 从有限列的投影误差寻找判别式

按次数增加保留列, 研究左定内积下的最佳逼近误差. 能否把误差趋零改写成只涉及保留指标、阶数和被逼近函数的可检验条件?

一起检验: 怎样由有限 Gram 矩阵判断无限逼近.

**从一个情形入手.** 在偶支和奇支上分别试验等差保留与二幂保留. 计算误差能否区分确实不在闭包内和有限矩阵病态这两种情形?

### 怎样由有限 Gram 矩阵判断无限逼近

设 $c>0$, $K_cf=-f''+cf$ 在 $H^2(-1,1)$ 中取边界条件 $f'(\pm1)=(f(1)-f(-1))/2$. 记 $H=D(K_c^{s/2})$, $0\le s<7/2$, 及 $\mathcal D=\{0,1,4,5,\ldots\}$. 令 $p_0=1$, $p_1=x$, $p_{2m+\epsilon}=x^{2m+\epsilon}-\frac m{m-1}x^{2m-2+\epsilon}$, $m\ge2$, $\epsilon=0,1$. 设 $N\subset\mathcal D$, 至少一个奇偶支满足 $\sum_{m\ge2,\,2m+\epsilon\in N}1/m<\infty$. 对任意 $f\in H$, 令 $d_j(f)$ 为 $f$ 到 $\operatorname{span}\{p_k:k\in N,\ k\le j\}$ 的 $H$ 距离. 能否从相邻截断的 Gram 矩阵中提取投影增量, 并按保留指标估计这些增量的平方和尾项, 从而判定 $d_j(f)\to0$?

## 已有依据

- [成员窗口](../../docs/SL_fractional_left_definite.tex)
- [收敛与发散两种情形](../../docs/SL_full_window_deletions_and_finite_constraints.md)
- [有限删项与中心迹](../../docs/SL_cofinite_all_orders.tex)
- [两种无限删法](../../literature/absorption-20260923/approximation/notes/04_infinite_deletions.md)
