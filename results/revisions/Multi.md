# 多开关约化, 最小化反射与局部变分

解析修订稿, 未经机械验证. 行号指各节所链的 TeX 源稿. 下列替换也适用于原摘要, 结论表和交叉引用中的同一断言. 原稿中的运行记录和审查标签只描述历史版本.

## Bmany-2 · 正谱完备性与固定编号的弱星连续性

[有限块约化原稿](../../docs/SL_gap_nge2_finite_reduction_proof.tex) · [退修记录](../../reports/reaudit-20261215/Bmany.md)

保留第 88-96 行主定理. 对每个有限 $R>1$ 和整数 $n\ge2$, 在完整可测盒 $K_R=\{\rho\in L^\infty(0,1):1\le\rho\le R\ {\rm a.e.}\}$ 上, Dirichlet 弦 $-u''=\lambda\rho u$ 的谱隙 $D_n=\lambda_{n+1}-\lambda_n$ 的最大值和最小值都达到. 每个全局极值子都有至多 $2n+1$ 块的两值代表元. 以下只替换谱论中的两步.

### 1. 替换第 166-180 行: 完备空间

在实空间 $H=H_0^1(0,1)$ 上记 $a(h,g)=\int h'g'$, $b_\rho(h,g)=\int\rho hg$, $\|h\|_a^2=a(h,h)$. 设 $T\ne0$ 紧, 非负且关于 $a$ 自伴. 对应正特征值的特征向量可选成 $H_+=(\ker T)^\perp$ 的正交基. 事实上 $H_+$ 不变, 且在其上 $h\ne0$ 时 $a(Th,h)>0$: 否则非负型的 Cauchy-Schwarz 不等式给出 $Th=0$.

在 $H_+$ 的单位球面取 $a(Th,h)$ 的上确界 $\mu>0$. 最大化序列取弱收敛子列, 像强收敛到极限 $h$ 的像, 从而 $a(Th,h)=\mu$. 由 $\|h\|_a\le1$ 和 $a(Th,h)\le\mu\|h\|_a^2$ 得 $\|h\|_a=1$. 沿球面切向变分得 $Th=\mu h$. 递归限制到已取向量在 $H_+$ 内的正交补, 直至补空间为零或得到无限正交归一列 $e_j$. 后一情形下 $\mu_j\downarrow0$, 否则 $Te_j=\mu_je_j$ 无收敛子列. 若还有单位向量 $g\in H_+$ 与整列正交, 则 $0<a(Tg,g)\le\mu_j$ 对所有 $j$ 成立, 矛盾.

由第 121-162 行, $a(T_\rho h,g)=b_\rho(h,g)$ 给出这样的算子, 且 $\rho\ge1$ 保证 $\ker T_\rho=0$. 故此时基在 $H$ 中完备, 正特征值有无限多个. 写 $\lambda_j=1/\mu_j$ 及 $u_j=\sqrt{\lambda_j}e_j$, 则 $b_\rho(u_i,u_j)=\delta_{ij}$, 可接用第 182-223 行的极小极大公式及单性.

### 2. 替换第 362-421 行: 极小极大的两侧

若 $\rho_j\rightharpoonup^*\rho$ 于 $K_R$, 固定 $k\ge1$, 在 $\rho$ 的前 $k$ 个模态所张空间 $V$ 中取球面 $S=\{h\in V:a(h,h)=1\}$. 它紧且不含零, 故 $\min_S b_\rho(h,h)>0$. 平方映射从 $L^2$ 到 $L^1$ 连续, 所以 $\{h^2:h\in S\}$ 紧. 在此集的有限 $\varepsilon$-网上用弱星收敛, 网外误差至多 $2R\varepsilon$, 得 $b_{\rho_j}(h,h)\to b_\rho(h,h)$ 在 $S$ 上一致. 分母最终有统一正下界, 从而
$$
\limsup_j\lambda_k(\rho_j)\le\lim_j\max_{h\in S}\frac1{b_{\rho_j}(h,h)}
=\lambda_k(\rho).
$$

沿实现下极限的子列取 $\rho_j$ 的前 $k$ 个质量正交归一模态 $u_{j,\ell}$. 因 $\|u_{j,\ell}\|_a^2=\lambda_\ell(\rho_j)\le(k\pi)^2$, 对有限个 $\ell$ 同时再取子列使 $u_{j,\ell}\rightharpoonup u_\ell$ 于 $H$, $u_{j,\ell}\to u_\ell$ 于 $L^2$. 由 Cauchy-Schwarz, $u_{j,\ell}u_{j,m}\to u_\ell u_m$ 于 $L^1$. 移动乘积误差乘以 $R$ 仍趋零, 固定乘积可作弱星测试, 故 $b_\rho(u_\ell,u_m)=\delta_{\ell m}$. 于是极限张成空间确为 $k$ 维. 对任意 $c\in\mathbb R^k$, 令 $w_j=\sum_\ell c_\ell u_{j,\ell}$, $w=\sum_\ell c_\ell u_\ell$. 有
$$
 b_\rho(w,w)=|c|^2,\qquad
 a(w,w)\le\liminf_j a(w_j,w_j)
 \le(\liminf_j\lambda_k(\rho_j))|c|^2.
$$
在该极限空间用极小极大公式即得反向不等式.

保留第 228-341 行的结点, 交错和紧性论证及第 424-667 行的存在性, 商函数计数, 有界方向变分与盒饱和论证. 第 716-723 行仅作历史扫描记录, 包括对更强猜想的数值观察. 本定理不以此断言一般权的精确零点数.

## Bmany-3 · 最小化 relay 的事件导数, Schur 分裂与紧反射带

[最小化方向原稿](../../docs/SL_gap_nge2_min_direction_progress.tex) · [退修记录](../../reports/reaudit-20261215/Bmany.md)

保留第 114-218 行的缩放及等范数重构, 第 224-299 行的辛端点关系和反射对合. 固定整数 $n\ge2$, 有限 $R>1,\mu>1$, 考虑
$$
 U''=-\rho U,\quad V''=-\mu^2\rho V,\quad
 (U,U',V,V')(0)=(0,1,0,q),\quad q>1.
$$
$S=U^2-\mu^2V^2$ 正时 $\rho=1$, 负时 $\rho=R$. 记 $A_n=T_U^{(n)}-T_V^{(n+1)}$, 上标为正零点序号. **公共终点根**指 $A_n=0$, 两时刻同为 $L$. **自洽根**还要求 $\int_0^L\rho U^2=\int_0^L\rho V^2$. 以下事件和局部符号公式只要求公共终点根. 记 $p=U'(L)$, $r_T=V'(L)$, 以 $r_T$ 区别于界面计算的 $r=\sqrt R$, $\delta=R-1$.

### 1. 替换第 305-352 行, 补第 536, 573-576 行: 相位与事件权

由能量
$$
 U'^2+\rho U^2-V'^2-\mu^2\rho V^2=1-q^2=-C_0<0
$$
及结点奇偶性, $V/U$ 在首尾的极限分别为 $q>1$ 和 $r_T/p<-1$. 交错及 $W=V'U-VU'<0$ 的证明同有限块稿第 287-320, 450-492 行, 对任意正缩放仍成立. 在每个 $U$ 结点区间 $V/U$ 的导数为 $W/U^2<0$, 依次穿过 $1/\mu,-1/\mu$. 故内事件 $t_1<\cdots<t_m$, $m=2n$, 均横截, $U_i=U(t_i)\ne0$, $V_i=V(t_i)=(-1)^{i+1}U_i/\mu$. 写
$$
 \gamma_i=\frac{U'_i}{U_i}-\frac{V'_i}{V_i}
 =\frac{S'(t_i)}{2U_i^2},\qquad
 \Delta\rho_i=\rho(t_i+)-\rho(t_i-)=-\delta\,\operatorname{sgn}\gamma_i.
$$
$\gamma_i$ 奇正偶负. 两相邻事件间令 $\rho_i$ 为胞密度,
$\theta_i=\sqrt{\rho_i}(t_{i+1}-t_i)$, $z_i=U_{i+1}/U_i$. 奇胞含一个 $V$ 零点而无 $U$ 零点, $z_i>0$; 偶胞相反, $z_i<0$.

**相位范围.** 以 $\sqrt{\rho_i}\,t$ 为时间, $U$ 与 $Y=\mu V$ 的频率为 $1,\mu$. 它们的正振幅 $A,B$ 满足 $\rho_i(B^2-A^2)=C_0$, 故 $B>A$. 在各端点 $|Y|=|U|$ 且 $|V'|>|U'|$, 所以 $\operatorname{sgn} S'=-\operatorname{sgn}(YY')$. 奇胞中 $|Y|$ 先减到零再增, 偶胞中 $|Y|$ 从增到减而不为零. 这是因为正弦在两个相邻零点之间只有一个绝对值极大点, 且上述端点导数指定了两端所在的半段.

奇胞将 $U$ 调号为正, 写其两端正弦相位为 $d,d+\theta_i\in(0,\pi)$. 高频到唯一零点的两段相位分别为 $\arcsin((A/B)\sin d)<d$ 和 $\arcsin((A/B)\sin(d+\theta_i))<\pi-d-\theta_i$. 相加得 $\mu\theta_i<\pi-\theta_i$. 偶胞记低频两端到胞内零点的相位为 $d_L,d_R\in(0,\pi)$, 和为 $\theta_i$. 高频同一半波的两端相位为 $b_L,\pi-b_R$, 其中 $b_j=\arcsin((A/B)\sin d_j)<d_j$. 故 $\pi>\mu\theta_i=\pi-b_L-b_R>\pi-\theta_i$. 综上
$$
 0<\theta_{\rm odd}<\frac{\pi}{\mu+1}<\theta_{\rm even}<\frac{\pi}{\mu}.
$$

**事件递推.** 固定 $R,\mu$, 先在末胞材料 $R$ 固定延拓的流上微分. 横截性和逐胞解析传播给出内事件时刻的隐函数. 取固定时间的 $(u,v)=q\partial_q(U,V)$, 在胞内 $w=Uu'-U'u=Vv'-V'v$ 为常数, 记作 $w_i$ (第 $i$ 个事件后, 首胞为 $w_0$). 初始两式均为零. 设 $d_i=u(t_i)/U_i-v(t_i)/V_i$. 对事件方程及两侧位置, 速度的连续条件求导, 得
$$
 q\partial_q t_i=-d_i/\gamma_i,\quad
 [u]=[v]=0,\quad
 [u']=\Delta\rho_i U_i\,q\partial_qt_i,\quad
 [v']=\mu^2\Delta\rho_i V_i\,q\partial_qt_i.
$$
故两个 Wronskian 的跳量确实相同, 且
$$
 w_i-w_{i-1}=a_i d_i,\qquad a_i=\delta U_i^2/|\gamma_i|>0.
$$
在胞内由正弦传播,
$$
 \frac{u(t_{i+1})}{U_{i+1}}-\frac{u(t_i)}{U_i}
 =\frac{w_i\sin\theta_i}{\sqrt{\rho_i}U_iU_{i+1}}.
$$
高频式将 $u,U,\theta_i,\sqrt{\rho_i}$ 换为 $v,V,\mu\theta_i,\mu\sqrt{\rho_i}$. 用 $V_iV_{i+1}=-U_iU_{i+1}/\mu^2$ 相减得
$$
 d_{i+1}-d_i=K_iw_i,\qquad
 K_i=\frac{\sin\theta_i+\mu\sin(\mu\theta_i)}{\sqrt{\rho_i}U_iU_{i+1}},
 \qquad \operatorname{sgn}K_i=(-1)^{i+1}.
$$

取路径关联矩阵 $B$ 的第 $i$ 行为 $e_{i+1}^T-e_i^T$, $D=\operatorname{diag}(a_i)$, $K=\operatorname{diag}(K_i)$, $L_-=K+BD^{-1}B^T$. 初值 $w_0=0,d_1=-1$. 消去 $d_i$ 得
$w_{i+1}=a_{i+1}((L_-)_{ii}w_i-w_{i-1}/a_i)$.
与顺序主子式的三对角递推比较, 空行列式取 $1$, 得
$$
 w_m=-\left(\prod_{i=1}^m a_i\right)\det L_-
 =-qp\,\partial_q U(L)=-qr_T\,\partial_q V(L).
$$
这里位置偏导保持时间 $L$ 不动. 两个简单终点的时刻导数分别为 $w_m/(qp^2)$ 和 $w_m/(qr_T^2)$. 因 $r_T^2-p^2=q^2-1$, 有
$$
 \partial_q A_n^c=\frac{q^2-1}{qp^2r_T^2}\,w_m,
$$
上标 $c$ 指末胞延拓. 第 4 节说明在根处这也是真实残差的导数.

第 346-351, 503 行的因果 Green 量采用以下明确归一化:
$$
 J=-\sum_{i=1}^m \operatorname{sgn}(\gamma_i)\,U_i^2\partial_qt_i
   =\sum_{i=1}^m \frac{U_i^2 d_i}{q|\gamma_i|}.
$$
等价地, 令 $G(t,s)$ 在 $t<s$ 为零, $t>s$ 满足 $G_{tt}+\rho G=0$, $G(s+,s)=0,G_t(s+,s)=1$. 则 $\partial_q U(t)=\sum_{t_i<t}G(t,t_i)\Delta\rho_iU_i\partial_qt_i$, 因其初值为零且导数跳量正是上式. $UG_t-U'G$ 在 $[t_i,L]$ 守恒给出 $G(L,t_i)=-U_i/p$. 因此 $p\partial_qU(L)=-\delta J$, $w_m=q\delta J$.

在第 354-403 行的矩阵记号下, 取 $B_o,C$ 分别为 $B$ 的奇行和偶行组成的矩阵. 令 $K_o=\operatorname{diag}(K_{2j-1})$, $W=\operatorname{diag}(-K_{2j})$, 两者均正定. 设
$$
 P=D+B_o^TK_o^{-1}B_o,\quad M=D+B^TK^{-1}B=P-C^TW^{-1}C,\quad H=CP^{-1}C^T-W.
$$
由 $\det(I+XY)=\det(I+YX)$ 先后对 $M$ 的两种写法展开,
$$
 \frac{\det D}{\det K}\det L_-=\det M
 =(-1)^{n-1}\frac{\det P}{\det W}\det H.
$$
因 $\operatorname{sgn}\det K=(-1)^{n-1}$, 两个待判行列式同号, 这也包括奇异情形. 于是
$$
 J<0\ \Longleftrightarrow\ \det L_->0
 \Longleftrightarrow\ \det H>0\ \Longleftrightarrow\ \partial_qA_n<0.
$$
零行列式对应上述 $q$ 变分的两个终端位置同时为零. 第 383 行的强弱比较仅指一般对称矩阵条件, 不主张在物理根集中已找到行列式为正而非正定的 $H$.

### 2. 替换第 411-438, 459-466, 493-503, 851-887, 943-950 行的分裂与衔接

**胞端公式.** 对 $0<\theta<\pi/\mu$ 再记
$$
 s=\sin\theta,\quad S_\theta=\sin(\mu\theta),\quad c=\cos\theta,\quad C=\cos(\mu\theta),
 \quad F=S_\theta/s,\quad \mathcal U=1/s+\mu/S_\theta,\quad Q=s+\mu S_\theta,
$$
$$
 x=\frac{Fc-\mu C}{F+\mu},\quad \varrho=\frac{\mu F+1}{F+\mu},
 \quad p_\theta=Q/\mathcal U,\quad
 e=\frac{(\mu^2-1)F(c+C)}{(F+\mu)^2},\qquad \kappa_\theta=1-x^2-p_\theta.
$$
$\mathcal U,\varrho$ 即第 858-862 行的角函数 $U,\rho$, 区别于轨道及材料. $x>0$ 由 $t\cot t$ 在 $(0,\pi)$ 严格递减得到, 又
$$
 \kappa_\theta=\frac{\mu sS_\theta(c+C)^2}{(S_\theta+\mu s)^2}.
$$
在上述两种严格相位域内 $\kappa_\theta>0$, 故 $x<1$. 后用 $+,-$ 分别表示正胞相位 $\alpha$ 和负胞相位 $\beta$. 由和差化积, $S_\theta-s$ 和 $c+C$ 在正胞为正, 负胞为负. 因此 $\varrho_+>1>\varrho_-$, $e_+>0>e_-$.

在幅比为 $z$ 的胞内定义 $g=\gamma_L/\sqrt{\rho_i}$, $h=-\gamma_R/\sqrt{\rho_i}$. 由 $V_R/V_L=-z$ 和两频率传播,
$$
 g=\frac{z-c}{s}+\mu\frac{z+C}{S_\theta}=\mathcal U(z-x),
 \qquad h=\mathcal U(1/z-x).
$$
这确定了第 418-421 行的 $A(\theta)=\mathcal U$, $k(\theta)=x$, 与第 783 行能量因子 $k_\mu$ 不同. 正胞 $g,h>0$ 给 $x<z<1/x$, 负胞则 $g,h<0$. 正胞左端轨道值若为 $U_L$, 其 $P$ 块为
$$
 U_L^2\left[\operatorname{diag}(\delta/g,\delta z^2/h)
       +\frac zQ\begin{pmatrix}1&-1\\-1&1\end{pmatrix}\right].
$$
写逆块为 $\left(\begin{smallmatrix}\ell&s_*\\s_*&r_*\end{smallmatrix}\right)$, 戴帽表示乘以 $U_L^2$. 由二阶求逆, 对 $D_*=\delta zQ+h+z^2g$ 有
$$
 (\widehat\ell,\widehat r,\widehat s)
 =\frac1{\delta D_*}\left(g(\delta zQ+h),\,h(\delta Q+zg)/z,\,gh\right).
$$

**三胞分裂.** 以下把[一般频率界面计算](../../collaborator_min_direction_verification/runs/R-20260816T034422Z-min-reflection-cont2/routes/general_mu_interface/report.md)直接写成 $E_L$ 与 $\Phi$ 的关系. 设 $n=2$, 按内部胞编号 $1,2,3$ 标记两个正胞逆块为 $\ell_1,r_1$ 和 $\ell_3,r_3$ (即按正块顺序的第一, 第二块). 写 $a=z_1>0$, $b=z_2=-B_0<0$, $W_2=|K_2|=Q_-/(r B_0 U_2^2)$. 在 $H=CP^{-1}C^T-W$ 中 $C$ 指偶行矩阵, $W$ 唯一的对角元为 $W_2$. 直接相乘得
$$
 H=r_1+\ell_3-W_2,\qquad
 U_2^2 H=a^2\widehat r_1+b^{-2}\widehat\ell_3+\frac{Q_-}{rb}.
$$
定义
$$
 x_*=\frac{\gamma_3-\gamma_2}{W_2}>0,\quad
 E_L=r_1x_*+\gamma_2,\qquad E_R=\ell_3x_*-\gamma_3.
$$
于是 $Hx_*=E_L+E_R$. 下面给出确切的左边余量.

令 $u=1/a$. 正胞两端低频导数除以右端值后, 右端的比值为 $(c_+-u)/s_+$, 负胞起点相应为 $r(b-c_-)/s_-$. 高频导数在该接口除以 $\mu V_2$ 后, 左右分别为 $(u+C_+)/S_+$ 与 $-r(b+C_-)/S_-$. 因而两个独立动量连续条件即第 1129-1132 行, 写成
$$
 \frac{u-c_+}{s_+}+r\frac{b-c_-}{s_-}=0,\qquad
 \frac{u+C_+}{S_+}+r\frac{b+C_-}{S_-}=0,
$$
其中 $S_\pm$ 指 $S_\theta$ 的对应值. 两式分别按 $(1,\mu)$ 和 $(\mu,1)$ 线性组合. 对单胞未知数 $z$ 相应的两项为 $\mathcal U(z-x)$ 及 $\mathcal U(\varrho(z-x)-e)$. 故令
$$
 \lambda=\mathcal U_+/\mathcal U_-,\quad d=\varrho_+-\varrho_-,\quad
 \eta=-e_-,\quad w=u-x_+,
$$
即得
$$
 B_0=\lambda w/r-x_-,\qquad
 w=\frac{e_+-r\eta/\lambda}{d},\qquad
 B_0>0\ \Longleftrightarrow\ r<r_B=\frac{\lambda e_+}{\eta+dx_-}.
$$
在实际界面 $w>0$, $A_0=1-x_+u>0$. 置 $T=A_0+\delta p_+u^2$, 则 $g_1=\mathcal U_+A_0/u$, $h_1=\mathcal U_+w=-\gamma_2$,
$D_*=\mathcal U_+(T+wu^3)/u^3$. 代入逆块公式和负胞两端的 $\gamma$ 得
$$
 U_2^2r_1=\frac{\mathcal U_+wT}{\delta(T+wu^3)},\qquad
 \frac{x_*}{U_2^2}
 =\frac{r^2(B_0^2+2x_-B_0+1)}{p_-}
 =\frac{\lambda^2w^2+r^2(\kappa_-+p_-)}{p_-}.
$$
相乘再减 $\mathcal U_+w$ 即得
$$
 E_L=\frac{\mathcal U_+w}{\delta p_-(T+wu^3)}\Phi,\qquad
 \Phi=(\lambda^2w^2+r^2\kappa_-+p_-)T-\delta p_-wu^3.
$$
前因子严格正. 时间反演使幅比取倒数, $\gamma$ 反号倒序, 两端逆块对角元互换, $W_2,x_*$ 不变 (直接反向读取, 不再缩放振幅). 因而实际右界面取反向的正负胞数据, 同一公式正好给 $E_R$. 两侧正胞相位无需相等. 以下统一用 $\Phi$ 判号, 只需一个方向的分子 $N_L=\mathcal U_+\mathcal U_-\Phi/u^3$, 不另用旧第 464 行的 $N_R$.

[原始界面算例](../../collaborator_min_direction_verification/runs/R-20260812T165103Z-mpo3a-cont4/routes/r9_min_complementary/derivation.md)说明, 第 438 行若只保留相位范围, 两端 $g,h$ 符号和 $\gamma$ 匹配, 则确实不能保证 $H>0$. 例如取 $\mu=2,r=6/5$,
$$
 \big(\tan(\theta_i/2)\big)_{i=1}^3=(1/5,49/50,1/50),\qquad
 (z_1,z_2,z_3)=(175175/1953879,-1/100,16826778/137555).
$$
用 $t=\tan(\theta/2)$, $\mathcal U=(1+t^2)/(t(1-t^2))$, $x=2t^2/(1+t^2)$, $Q=2t(5-3t^2)/(1+t^2)^2$ 代入上式, 两正胞 $x<z<1/x$, $h_1+rg_2=rh_2+g_3=0$, $-73<U_2^2H<-72$. 但第一动量式左边除以 $r$ 为 $119315789/5390000\ne0$. 这是放松条件的例子, 并非真实轨道.

### 3. 补第 442-491, 506-508, 573-616 行: $\mu=2$ 的有理判号

取 $x=\tan(\alpha/2),y=\tan(\beta/2)$ (此处无下标 $x$ 改指半角正切), $X=x^2,Y=y^2$. 由相位范围 $0<X<1/3<Y<1$. 第 451-456 行是上面两个动量方程的解. 第 457 行的等价只指幅比符号 $a>0,b<0$ 与 $D_a>0,N_b>0$ 的等价, 不是完整轨道存在条件. 令
$$
 Z=\frac{rx(3Y-1)}{y(1-3X)},\qquad C_1=(3Y-1)(1-Y),\quad E=C_1+2Y(Y-X).
$$
第 473 行的 $\kappa$ 即 $Z$, 第 593, 601 行的 $\kappa_0=Z/r$, $\kappa_D=(1-4X+X^2+2XY)/((1-X)(1-3X))$. 展开分子得
$$
 N_b=y(1-Y)(1-3X)-rxE,\qquad N_b|_{r=1}=(x+y)(1-xy)(1-y^2-2xy).
$$
故 $N_b>0$ 给出 $\kappa_0<Z<C_1/E<1$ 及 $4XY<(1-Y)^2$. 由
$$
 M=(Y-X)(1+X),\quad T_0=(1-X)(1-3X)(1-Z),\qquad
 D_a/y=2X(Y-X)+T_0,\quad w=T_0/M,\quad u=2X/(1+X)+w
$$
知 $D_a>0$. 第 606-612 行括号 $\kappa(1-3X)+2X+Y-1$ 在 $Z=C_1/E$ 时已严格负, 故实际 $0<a<1$. 若 $n\ge3$, 第三内胞为正胞, 左右均有负邻胞. 从右界面得 $0<z_3<1$, 从反向左界面得 $0<1/z_3<1$, 矛盾. 这保留第 618-642 行的非存在结论, 不用等范数.

为使第 487 行的有限代数计算可以直接复核, 令
$$
 p(t)=\frac{2t(1-t)(5-3t)}{(1+t)^3},\qquad k(t)=\frac{(1-t)(1-3t)^2}{(1+t)^3}.
$$
在第 2 节的 $\Phi$ 内使用
$$
 (p_+,p_-,\kappa_-)=(p(X),p(Y),k(Y)),\quad A_0=1-\frac{2Xu}{1+X},
$$
$$
 \lambda^2=\frac{Y(1+X)^2(1-Y)^2}{X(1-X)^2(1+Y)^2},\quad
 r^2=\frac{Z^2Y(1-3X)^2}{X(3Y-1)^2},\quad\delta=r^2-1.
$$
上述各式仅为正弦和余弦的半角代换. 第 461 行将 $N_L$ 乘其所列分母定义 $P$, 用 $\mathcal U_+=(1+X)/(x(1-X))$ 及负胞的同式, 第 481 行的多项式正是
$$
 Q_{\rm pol}=\frac{(3Y-1)^2}{Y^2}P
 =\frac{(3Y-1)^2 X(1+X)^2(1+Y)^3M^3}{Y(1-X)(1-Y)}\,\Phi.
$$
右边乘子在实际域严格正. 可依下列有限求和验算, 全程只需有理运算:

1. 右式通分, 分子除以分母, 余式为零. 将商中的 $X,Y,Z$ 换成 $\xi/3,(1+2\nu)/3,\zeta$, 再乘 $2187/2$. 记所得幂系数为 $c_{abc}$, 其中非零项 252 个, 分次为 $(10,6,6)$.
2. 对 $0\le i\le10$, $0\le j,l\le6$, 取 $W(d,i,a)=\binom ia a!(d-a)!$. 按三重循环累加
$$
 b_{ijl}=\sum_{a=0}^i\sum_{b=0}^j\sum_{c=0}^l
 c_{abc}W(10,i,a)W(6,j,b)W(6,l,c).
$$
   这是 Bernstein 系数乘以 $10!6!6!$, 因为 $t^a$ 在 $d$ 次基底中的第 $i$ 个系数为 $\binom ia/\binom da$ (二项式展开 $t^a(t+1-t)^{d-a}$).
3. 按 $l=0,\ldots,6$ 各检查 $11\cdot7$ 项, 每层最小值均为 $0$, 零项数依次为 $35,32,17,17,15,17,19$, 各层最小非零值依次为
$$
 \begin{gathered}
 1031956070400,\ 859963392000,\ 285380444160,\ 764411904000,\\
 1299500236800,\ 1401421824000,\ 955514880000.
 \end{gathered}
$$

所以 387 项正, 152 项零. 开立方体内每个基函数严格正, 故 $\Phi>0$. 分别用于两个实际界面, 得 $Hx_*=E_L+E_R>0$. 这证明任意有限 $R>1$ 下 $n=2,\mu=2$ 的每个公共终点根均有 $H>0$, 从而 $\det L_->0,J<0,\partial_q A_2<0$. 此处的有理计算与一般 $\mu$ 的区间计算无关.

### 4. 补第 514-565 行, 替换第 656-660 行: 末胞延拓及紧带

保留负能量下全局初值问题, 同向根唯一性及反射论证. 第 518-532 行的连续依赖同样适用于 $(R,\mu,q)$ 在 $R,\mu,q>1$ 内同时变化: 在有界时间段上, 一阶系统给出状态和分段加速度的一致界. 子列状态一致收敛, 能量中的势能差可写成 $\min(S,RS)$, 故极限仍有负能量. 非共同的 $S=0$ 点必横截, 共同零点由两斜率平方差严格负得穿孔邻域 $S<0$. 零集闭且各点孤立, 因而有限. 材料在零集外逐点收敛, 积分方程给出极限流, 唯一性给出全列收敛. 简单零点和初始斜率非零保证固定序号的终点连续.

**末胞的两个用途.** 在公共终点根 $(R_*,\mu_*,q_*)$ 处, 内部 $m$ 次横截依次用隐函数定理延拓. 事件间远离过零点的紧段有严格符号余量, 起点由 $1-\mu_*^2q_*^2<0$ 的二次项控制. 因而直到第 $m$ 次事件后某个固定时刻 $L-\epsilon$, 实际流与上述事件延拓相同. 以后保持末胞材料 $R$ 不变, 分别求两模态在 $L$ 附近的简单零点并相减, 得到有限维实解析函数 $A_n^c(R,\mu,q)$.

固定 $R,\mu$, 令 $h=q-q_*$, $s=t-L$. 延拓流满足
$$
 S^c\le-cs^2+C(|h||s|+h^2)
$$
因为根处二次系数 $p^2-\mu^2 r_T^2<0$ 且两位置在 $L$ 为零. 对 $0<|h|$ 充分小, 取固定大 $C_1$, 在 $-\epsilon\le s\le-C_1|h|$ 内 $S^c<0$, 两流相同. 两个延拓零点在 $|s|\le C_1|h|/2$ 内. 在 $|s|\le C_1|h|$ 内, 两流速度有界, 位置均为 $O(|h|)$, 故加速度差为 $O(|h|)$. 从窗口左端积分得速度差 $O(h^2)$, 位置差 $O(|h|^3)$. 两个延拓斜率各自远离零, 实际流相应位置在窗口两端异号且单调, 所以两时刻各只移 $O(|h|^3)$. 这给出根处 $\partial_q A_n=\partial_q A_n^c$, 不要求邻域内两函数相等. 因此第 554-565 行的连续残差论证适用, $n=2,\mu=2$ 时至多一根, 有根则反射固定.

另一方面, 任意邻近参数的**公共终点根**也恰有 $m$ 个内事件. 前 $m$ 个已经在 $L-\epsilon$ 之前延拓, 两个实际终点趋于 $L$. 故共同终点前不再有别的事件, 其末段确为同一延拓, 该根必满足 $A_n^c=0$. 这是使用有限维隐函数定理所需的包含关系.

**自洽根列的紧性.** 固定 $K=[1+\eta,M]$, $\eta>0,M<\infty$, 及 $n$. 取 $R_j\in K,\mu_j\to2$ 的任意自洽根列. 按第 182-187 行重构至 $[0,1]$, 取两模态质量归一且左斜率为正. 其 $2n$ 个接口组成升序向量 $x^{(j)}$. 取子列 $R_j\to R_*$, $x^{(j)}\to x^*$ 于闭单纯形, 暂容许任意零宽块. 由区间对称差估计有 $\rho_j\to\rho_*$ 于 $L^1$, 其中 $1\le\rho_*\le M$, 也有弱星收敛. 由 Bmany-2 的固定编号谱连续性, $a_j=\lambda_n(\rho_j),b_j=\lambda_{n+1}(\rho_j)$ 各收敛, $b_*>a_*>0$, $\sqrt{b_*/a_*}=2$. 对初值 $(0,1)$ 的射击解, 一阶积分方程之差及 Gronwall 估计给
$\|y_j-y_*\|_{C^1}\le C\|\lambda_j\rho_j-\lambda_*\rho_*\|_1\to0$.
$\int\rho_j y_j^2\to\int\rho_* y_*^2>0$, 故定向的质量归一模态 $u_j,v_j$ 及 $f_j=a_ju_j^2-b_jv_j^2$ 均在 $C^1$ 收敛.

极限 $f_*$ 的内零点有限且简单, 因为交错排除了共同内零点, 且 $v_*/u_*$ 在每个结点区间导数严格负. 在 $f_*\ne0$ 处符号最终固定, 故极限仍满足最小化饱和律 $\rho_*=1$ 于 $f_*>0$, $\rho_*=R_*$ 于 $f_*<0$ (a.e.). 每个实际材料跳点必有 $f_*=0$. 于是
$$
 u_*'^2-v_*'^2+\rho_* f_*\equiv-2(b_*-a_*):
$$
块内守恒, 跳量为 $[\rho_*]f_*=0$, 积分用分部积分及质量归一. 因此左右斜率比分别大于 $1$ 和小于 $-1$. 每格恰穿过 $\pm\sqrt{a_*/b_*}$ 各一次, $f_*$ 恰有 $2n$ 个简单内零点. 因 $R_*>1$, 每个变号点又必是有效跳点. 若原 $2n$ 个接口有任何合并或到达端点, 剩余有效跳点必少于 $2n$, 矛盾. 故 $x^*$ 在开单纯形内, 极限为自洽根. 此处没有对未归一的任意公共终点根列断言紧性.

$n\ge3$ 时上述极限与第 3 节的收缩矛盾, 得固定 $n$ 的空带. $n=2$ 时若有非对称自洽根列趋于此切片, 由归一化模态的 $C^1$ 收敛及端点斜率非零,
$$
 q_j=v_j'(0)/u_j'(0)\to q_*,\qquad
 q_j^\sharp=|v_j'(1)/u_j'(1)|\to q_*^\sharp=q_*.
$$
最后一个等号由切片反射固定得到. 反射不改 $(R_j,\mu_j)$, 非对称性和定向初值唯一性又保证 $q_j^\sharp\ne q_j$. 但两者都解 $A_2^c=0$, 而 $\partial_q A_2^c(R_*,2,q_*)<0$. 隐函数定理在该点附近对每组 $(R,\mu)$ 只容许一个附近的 $q$, 矛盾. 因此第 646-653 行的两个带宽存在, 只对指定 $K,n$ 作保证.

### 5. 补第 716-761, 1184-1190 行: 平移强迫和降阶例

保留第 663-843 行的森林公式, 缺陷和与平移速度. 对 $f=M\gamma$ 给出可核对的分量式. 令
$$
 \chi_i=C_0\frac{\sin\theta_i}{\sin\theta_i+\mu\sin(\mu\theta_i)}
 \quad(1\le i<m),\qquad \chi_0=q^2,\quad\chi_m=r_T^2.
$$
在第 $i$ 胞记 $E_{V,i}=V'^2+\mu^2\rho_iV^2$. 以平移场 $(U',V')$ 代入第 1 节的两个胞内传播式, 两个 Wronskian 分别为 $C_0-E_{V,i}$ 和 $-E_{V,i}$, 得
$(\gamma_{i+1}-\gamma_i)/K_i=\chi_i-E_{V,i}$.
首末胞 $E_{V,0}=\chi_0,E_{V,m}=\chi_m$. 又 $a_i\gamma_i=-\Delta\rho_i U_i^2=E_{V,i-1}-E_{V,i}$, 故
$$
 f_i=(D\gamma+B^TK^{-1}B\gamma)_i=\chi_{i-1}-\chi_i.
$$
奇胞 $\chi_i<C_0/(1+\mu)$, 偶胞反向, 两端 $\chi_0,\chi_m>C_0$. 故 $f_i$ 与 $\gamma_i$ 同号, $\gamma^Tf>0$, 且 $f^TP^{-1}f>0$. 这补足第 1188 行, 不比较这两个量.

第 761 行的[降阶例](../../collaborator_min_direction_verification/runs/R-20260816T034422Z-min-reflection-cont2/routes/det_forest/report.md)取
$$
 P_1^{-1}=\begin{pmatrix}1&1/2\\1/2&5/4\end{pmatrix},\quad
 P_2^{-1}=\begin{pmatrix}103/52&3/2\\3/2&103/52\end{pmatrix},\quad
 P_3^{-1}=\begin{pmatrix}5/4&1/2\\1/2&1\end{pmatrix},
$$
$$
 W_1=W_2=71/26,\quad
 \gamma=(28/5,-1,45/26,-45/26,1,-28/5)^T.
$$
这里按正块顺序编号. 求逆得事件权 $(3/4,1/2,52/181,52/181,1/2,3/4)$ 和奇边 $K=(2,4525/4056,2)$ (仅列奇指标). 取 $\mu=2,C_0=17/2$, $\chi_0=\chi_6=19/2$, 内胞余弦依次为 $(13/16,37/192,63/88,37/192,13/16)$, 相位取 $(0,\pi)$ 内值. 这给出上述相位范围及 $\chi_i=C_0/(1+4\cos\theta_i)$, 对应差分与矩阵乘法均给 $f=(15/2,-14/5,13/5,-13/5,14/5,-15/2)^T$. 但 $v=W^{-1}C\gamma=(1,1)^T$, $H$ 对角元 $1/2$, 非对角元 $-3/2$, 故 $q_1=q_2=-1,e_1=3/2,\det H=-2$. 实际正胞须有
$$
 (R-1)^2=K_i^2a_i a_{i+1}|\gamma_i\gamma_{i+1}|/Q_i^2.
$$
对 $i=1,3$ 右边分别为 $57344/41905$ 和 $52707600/1246373479$, 故此例仅否定从所列降阶条件推出正性.

### 6. 补第 889-1031 行, 替换第 1033-1113, 1288, 1298-1301, 1314 行: 条件桥的精确前提

在正胞令 $D_0=S_\alpha+\mu s$, $N=S_\alpha c-\mu s C$, $A=(\mu+1)\alpha/2$, $B=(\mu-1)\alpha/2$, $q_a=B/A$. 代入第 2 节的角函数得
$$
 p_+(\varrho_+-1)-x_+e_+
 =\frac{(\mu-1)sS_\alpha}{D_0^3}
 \left[QD_0(S_\alpha-s)-(\mu+1)N(c+C)\right].
$$
方括号用 $\alpha=A-B,\mu\alpha=A+B$ 展开为
$$
 2(\mu+1)^2\cos^3 A\cos B
 \left[q_a\tan A-\tan B(\cos^2 B+q_a^2\sin^2 B)\right]>0,
$$
因 $0<B<A<\pi/2$ 且 $\tan t/t$ 严格递增. 于是
$$
 p_+-x_+w>p_+\frac{1-\varrho_-}{d}>0,\qquad
 A_0=\kappa_++p_+-x_+w>K_{\rm new}=\kappa_++p_+\frac{1-\varrho_-}{d}.
$$
保留第 904-942 行的拆项, 配方与阈值 $\tau$. 在每个实际三胞字上 $1<r<r_B$ 对两侧各自成立, 所以 $\delta<\min(\tau_L,\tau_R)$ 保证两侧 $\Phi>0$, 第 2 节遂给 $H>0$. 这是逐相位阈值.

保留第 959-996 行立方体坐标, $g=\lambda^2p_+/p_-$, $\Psi,\ell,D(r)$ 的定义, 将第 997-1001 行未定义的中间量删去. 直接有
$$
 \Phi-\Psi=(r^2\kappa_-+p_-)A_0+\delta p_+r^2\kappa_-u^2>0,
$$
$$
 \Psi=w^2\big(\lambda^2A_0-\delta p_-u^2(1-g)\big)
        +\delta p_-u^2(p_+-x_+w).
$$
故 $g\ge1$ 时成立. 若 $g<1$, 则 $\ell=2(x_++(1-g)w)+(1-g)u>(1-g)u$. 一旦 $D(r)=gK_{\rm new}-\delta p_+u\ell>0$, 便有
$\lambda^2 A_0>\lambda^2 K_{\rm new}>\delta p_-u\ell>\delta p_-u^2(1-g)$, 也得 $\Phi>0$.

第 1002-1016 行中 $u_0,\ell_0$ 和 $u_1,\ell_1$ 分别在 $r=1,r_B$ 取值. 令 $r=1+(r_B-1)z$, 则 $r^2-1$ 的二次 Bernstein 系数为 $(0,r_B-1,r_B^2-1)$, $u,\ell$ 为一次式. 以二项式系数加权卷积便得原稿 $N_i$, $B_i=gK_{\rm new}-p_+N_i$. 按[角变量换算](../../collaborator_min_direction_verification/runs/R-20260816T034422Z-min-reflection-cont2/routes/r14_r17_bridge_rebind/bridge_proof.md)第 6 节, 对第 961-974 行的 $k,A_+$ 定义
$$
 q_0=\tan(kA_+)/k,\quad a_0=q_0/\tan A_+,\quad
 c_p^2=(a_0^2+q_0^2)(1+k^2q_0^2)/q_0^2,\quad
 P_+=c_p^2 p_+,\quad \widehat N_i=c_p^2N_i,\quad
 G_i=gK_{\rm new}c_p^4-P_+\widehat N_i.
$$
开立方体中 $0<kA_+<A_+<\pi/2$, 故 $G_i=c_p^4 B_i$ 与 $B_i$ 同号. **条件定理**仍为: 若对每个 $0<k,t,y<1$ 且 $g<1,r_B>1$ 的点都有 $G_i>0$ ($1\le i\le4$), 则因 $B_0=gK_{\rm new}>0$, 得整段 $D(r)>0$. 结合另一半域, 第 2 节的两侧分裂及第 1, 4 节的导数与连续残差论证, 对每个固定有限 $\mu>1,R>1$, $n=2$ 时每个公共终点根均有 $H>0,\partial_q A_2<0$, 从而至多一根且有根必反射固定.

**计算范围.** 内立方体 $[1/64,63/64]^3$ 的 $1/4$ 余量, $t=0$ 的五图表, $t\ge1-2^{-17}$ 的高端邻域, 以及 27 胞中 16 胞完成和 11 胞剩余, 在此均只转述原稿所引外部计算报告. 本修订不将其盒数, 误差界, 图表拼接或覆盖范围列为已证明的前提. 故仍须在上述全部保留内点证明四个系数为正, 不能仅将旧清单的 11 胞作为待证域. 第 1064-1082 行保留为独立不等式: $\pi/2<\theta<\pi$, $x=-\tan\theta>0$ 时 $x^2(\theta-x)/(2(\theta+x))<1/4$. 此处 $\theta=\pi-\arctan x$, 且原式的有理函数 $R(x)$ 在 $[1,27/20]$ 递减, 因其导数分子 $4x^4-8x^2-1<0$. 故该段的极小值估计适用, 其本身不证明该式覆盖任何图表.

### 7. 替换第 1210, 1233-1266 行: 跨根端点序与局部消项

固定 $(R,n,\mu)$ 取两个根, 如第 1214-1232 行将各自的 $U_j,V_j$ 在 $L_j x$ 取值并除以 $L_j$. 记 $X_j=(u_j,v_j)^T$, $A_j=L_j^2\rho_j$ (密度已拉回单位区间), $D=\operatorname{diag}(1,\mu^2)$. 在两套接口并集上取右减左跳量, 同点跳变相加. 按[双根恒等式](../../collaborator_min_direction_verification/runs/R-20260816T034422Z-min-reflection-cont2/routes/cross_picone/report.md)第 3 节定义
$$
 \Psi_{12}=\frac12\int_0^1(A_1-\mu^2A_2)(u_1'v_2-u_1v_2')\,dx
 +\frac12\sum_t[\Delta(A_1+\mu^2A_2)]_t u_1(t)v_2(t),
$$
$$
 \Psi_{21}=\frac12\int_0^1(\mu^2A_1-A_2)(v_1'u_2-v_1u_2')\,dx
 +\frac12\sum_t[\Delta(\mu^2A_1+A_2)]_t v_1(t)u_2(t).
$$
第 1221 行分别用矩阵单位 $E_{12},E_{21}$, 积分第 1225-1231 行并相减. 因两根的同序端点导数同号, 相邻序号反号, 令 $h_j=|r_j|/|p_j|$ 得
$$
 |p_1p_2|(h_1-h_2)=p_1r_2-r_1p_2=q_2-q_1+\Psi_{12}-\Psi_{21}.
$$
故 $q_1<q_2$ 时, 端点序 $h_1\le h_2$ 等价于 $\Psi_{12}-\Psi_{21}\le-(q_2-q_1)$, 仅有负号不足.

最小化律给 $(\rho_1-\rho_2)(S_1-S_2)\le0$, 其中 $S_j=u_j^2-\mu^2v_j^2$. 在根 1 单独跳变的自由局部数据中取 $X_1=(\mu,1)^T$, $X_2=(t,1)^T$, $0<t<\mu$. 根 2 的材料侧别固定, 但斜交叉因子 $\mu-\mu^2t$ 在 $t=1/\mu$ 两侧异号. 对任意固定常矩阵 $C$, 若要求根 1 的跳项 $\Delta A_1 X_1^TDCX_2/2$ 在两条射线 $X_1\parallel(\pm\mu,1)^T$ 上对开集中的自由 $X_2$ 恒为零, 则
$$
 \begin{pmatrix}\mu&\mu^2\\-\mu&\mu^2\end{pmatrix}C=0.
$$
因行列式 $2\mu^3\ne0$, 只能 $C=0$, 这也消掉了端点交叉量. 加上各自单根项不能改变该双线性系数, 可对两根自由数据分别作一次差分看出. 此结论只排除固定系数下逐事件恒等消去自由交叉项, 不排除借完整轨道约束控制积分及跳量之和.

保留第 1115-1206 行共享对比度的必要条件与四边际恒等式. 一般 $\mu$ 的全立方体正性, $n=3$ 的四边际不等式及一般 $n$ 的全局反射仍未得证.

## Blocal-1 · 移动界面的质量型微分与点值谱和

[局部对称原稿](../../docs/SL_gap_nge2_symmetry_local_proof.tex) · [退修记录](../../reports/reaudit-20261215/Blocal.md)

以下替换第 87-92 行关于移动界面的依据和第 808-814 行的证明, 补第 440-456, 817-835 行. 固定整数 $n\ge2$, 有限 $R>1$ (在常密度点附近允许参数延拓至 $R>0$), 两种图案任取其一, $x\in U=\{0<x_1<\cdots<x_{2n}<1\}$. SUP 从 $1$ 起与 $R$ 交替, INF 从 $R$ 起与 $1$ 交替. 记 $\rho_x$ 为该密度, $s_i=\rho_x(x_i+)-\rho_x(x_i-)$, $a=\lambda_n,b=\lambda_{n+1},D=b-a$, $f=au_n^2-bu_{n+1}^2$, $F_j=f(x_j)/b$. 模态按 $\int\rho_x u_k^2=1$, $u_k'(0)>0$ 选取. 谱与接口值的微分适用于任意内部配置, 不先假定 $F=0$.

### 1. 固定空间上的微分

取 $H=H_0^1(0,1)$, $\mathfrak a(h,g)=\int h'g'$, $b_x(h,g)=\int\rho_x hg$. 在此能量范数下 $\|h\|_\infty\le\|h\|_H$ 且 $|h(t)-h(y)|\le\|h\|_H|t-y|^{1/2}$. 固定 $R$, 对足够小的位移向量 $d$ 作有向积分:
$$
 b_{x+d}(h,g)-b_x(h,g)=-\sum_i s_i\int_{x_i}^{x_i+d_i}h(t)g(t)\,dt .
$$
以 $h(x_i)g(x_i)$ 替换各被积函数的总误差不超过
$\frac43\sum_i|s_i||d_i|^{3/2}\|h\|_H\|g\|_H$.
因此在有界双线性型范数下
$$
 \partial_i b_x(h,g)=-s_i h(x_i)g(x_i).
$$
点值泛函按上述 Hölder 界连续依赖位置, 故这是连续的 Fréchet 微分. 同样结论经 $\mathfrak a(T_xh,g)=b_x(h,g)$ 传到算子范数. 不对不连续的 $\rho^{-2}$ 或 $u_k''$ 与点质量作乘积.

### 2. 有限维隐函数和归一化如何给出能量空间导数

令 $y$ 为左端数据 $(0,1)$ 的射击解, $\mathcal D(\lambda,R,x)=y(1)$. 在任何 $R>0,x\in U,\lambda>0$ 附近逐块用第 440-446 行矩阵. 各块初值向量, 末值向量及 $\mathcal D$ 对参数实解析. 在 Dirichlet 根处, 令 $z=\partial_\lambda y$, 则
$$
 (y'z-yz')'=\rho_x y^2,\qquad
 y'(1)\partial_\lambda \mathcal D=\int_0^1\rho_x y^2>0.
$$
各固定接口的两侧状态对 $\lambda$ 微分仍匹配, 积分没有跳项. 因此有限维隐函数定理给出解析特征根. 它保持第 $k$ 个编号: 参数收敛给出密度在 $L^1$ 收敛, 从而 $\|T_{\rm new}-T_{\rm old}\|\le\|\rho_{\rm new}-\rho_{\rm old}\|_1$, 按紧自伴极小极大公式 $1/\lambda_k$ 连续, 再用局部根唯一性. 这也允许在 $R=1$ 两侧应用隐函数定理.

在第 $k$ 根上写 $x_0=0,x_{2n+1}=1$, 第 $j$ 块宽 $\ell_j=x_j-x_{j-1}$, 密度 $\sigma_j$. 用该块解析初值和传播长度 $t-x_{j-1}$ 定义解析延拓 $Y_j(t;R,x)$. 则
$$
 N^2=\sum_{j=1}^{2n+1}\sigma_j\ell_j
 \int_0^1 Y_j(x_{j-1}+\ell_j s;R,x)^2\,ds>0,\qquad u_k=y/N.
$$
积分在固定区间上, 正弦和余弦的局部幂级数在紧区间可一致积分, 故 $N$ 取正平方根实解析. 如此既固定质量, 也固定左斜率符号. 归一化接口值取相邻任意一块的端值均相同且解析. 所以 $F$ 实解析. 在 $R=1$ 的根 $x^*$, $D_xF=\operatorname{diag}(f_1'(x_j^*)/b)$ 由第 198-261 行可逆, 第二次有限维隐函数定理给出原稿所用局部支.

还需说明能在固定 $H$ 中微分弱方程. 对每块延拓 $Y_j/N$ 在**固定空间点**按 $x_i$ 求偏导, 拼成 $v_i$. 因相邻延拓在移动接口的位置值和空间导数一致, 对位置匹配式全微分时两侧的移动项相消, 所以 $v_i$ 连续且端点为零, 分块光滑, 属于 $H$. 对位移 $d$, 除各接口扫过的条带外, 同块 Taylor 公式给
$$
 \partial_t\left(u_k(x+d)-u_k(x)-\sum_i d_i v_i\right)=O(|d|^2),
$$
此处 $u_k(x)$ 表示配置 $x$ 的整条函数. 条带总长 $O(|d|)$, 其中新旧两块的空间导数各与原接口的共同斜率相差 $O(|d|)$, 因为各块延拓及其一阶空间导数局部光滑. 加上线性项后条带内误差仍为 $O(|d|)$. 取 $L^2$ 范数得 $H$ 余项 $O(|d|^{3/2})$, 故 $v_i=\partial_i u_k$ 于 $H$. 特别地
$$
 \partial_i[u_k(x_j)]=v_i(x_j)+\delta_{ij}u_k'(x_j).
$$
这里没有把分块解析性当作整条模态在高阶范数中的解析性.

### 3. 模态投影和 Jacobian

微分 $\mathfrak a(u_k,h)=\lambda_k b_x(u_k,h)$ 及 $b_x(u_k,u_k)=1$ 得
$$
 \mathfrak a(v_i,h)-\lambda_k b_x(v_i,h)
 =(\partial_i\lambda_k)b_x(u_k,h)-\lambda_k s_i u_k(x_i)h(x_i),\qquad
 2b_x(v_i,u_k)=s_i u_k(x_i)^2 .
$$
以 $h=u_k$ 测试给 $\partial_i\lambda_k=\lambda_k s_i u_k(x_i)^2$, 从而 $\partial_iD=-s_i f(x_i)$. 对 $R>1$, $s_i\ne0$, 故开单纯形内驻点恰满足 $F=0$. 取 $h=u_l$, $l\ne k$, 得
$$
 b_x(v_i,u_l)=\frac{-\lambda_k s_i u_k(x_i)u_l(x_i)}{\lambda_l-\lambda_k}.
$$
$u_l/\sqrt{\lambda_l}$ 为 $H$ 的能量正交归一基 (Bmany-2 第 1 节). 因 $\mathfrak a(v_i,u_l)=\lambda_l b_x(v_i,u_l)$, 展开 $v_i$ 的 $u_l$ 系数正是 $b_x(v_i,u_l)$. 点值 $h(t)$ 的能量表示元为 $G_t(y)=\min(t,y)-ty$, 故 Parseval 给出
$$
 \sum_l\frac{u_l(t)^2}{\lambda_l}=\|G_t\|_H^2=t(1-t).
$$
对固定 $k$, $\sup_{l\ne k}\lambda_l/|\lambda_l-\lambda_k|<\infty$. 由 Cauchy-Schwarz,
$\widetilde G_k(t,y)=\sum_{l\ne k}u_l(t)u_l(y)/(\lambda_l-\lambda_k)$ 逐点绝对收敛. 能量展开可连续取值, 因而
$$
 v_i(t)=\tfrac12 s_i u_k(x_i)^2 u_k(t)
        -\lambda_k s_i u_k(x_i)\widetilde G_k(t,x_i).
$$

对固定 $t$, $\partial_i(\lambda_k u_k(t)^2)$ 等于
$$
 2s_i\lambda_k u_k(x_i)^2u_k(t)^2
 -2s_i\lambda_k^2u_k(x_i)u_k(t)\widetilde G_k(x_i,t).
$$
现在设 $R>1$, $F=0$, 令 $w_j=a u_n(x_j)^2=b u_{n+1}(x_j)^2$. 两式相减后令 $t=x_j$, 另加移动项 $\delta_{ij}f'(x_j)$. 残差分母的微分项因 $f(x_j)=0$ 消失. 故
$$
 \begin{aligned}
 bJ_{ji}&=\delta_{ij}f'(x_j)+\widetilde M_{ji},\\
 \frac{\widetilde M_{ji}}{s_i}
 &=\frac{2w_iw_jD}{ab}
 -2a^2u_n(x_i)u_n(x_j)\widetilde G_n(x_i,x_j)\\
 &\quad+2b^2u_{n+1}(x_i)u_{n+1}(x_j)\widetilde G_{n+1}(x_i,x_j).
 \end{aligned}
$$
对 $R>1$, 由邻域内的梯度公式 $\nabla D=-b\operatorname{diag}(s_i)F$ 在根处求导, 得
$$
 \operatorname{Hess}D=-b\operatorname{diag}(s_i)J=-b(R-1)^2K,\quad
 K=\operatorname{diag}(1/s_i)J,\qquad
 \det J=(-1)^n(R-1)^{2n}\det K .
$$
$K$ 对称, $\det K>0$ 单独不提供惯性. 这里 $K$ 是矩阵, 与结构定理中的标量能量差不同.

### 4. 替换第 844-846, 859-864 行: 严格性属于总和

对内接口 $t=x_j$,
$$
 \Sigma'(t)=\sum_{l\ne n,n+1}
 \frac{\lambda_l u_l(t)^2D}{(\lambda_l-b)(\lambda_l-a)}>0.
$$
尾项受常数倍 $u_l(t)^2/\lambda_l$ 控制. 分母两因子同号, 因而各项非负. $n\ge2$ 时第一模态未删去且无内零点, 故第一项严格正. 在 $b\widetilde G_{n+1}-a\widetilde G_n$ 中合并共同指标后其余两项之和为
$$
 -\frac{b u_n(t)^2+a u_{n+1}(t)^2}{D}
 =-\frac{2w_j}{D}-\frac{w_jD}{ab}.
$$
故第 839-856 行的部分分式及对角公式保留.

**逐项严格正的反证.** 取 $n=2$ 的 SUP 局部对称支, 半区三段长度为 $p=x_1,w=x_2-x_1,q=1/2-x_2$, 加下标 $0$ 表示 $R=1$. 若在一整个右邻域中所有 $l\ge4$ 的模态均不在任何接口取零, 则每个固定 $l$ 在各开块的零点数恒定. 这是因为简单零点随参数连续, 不能穿出端点或接口. 对给定 $R$, 每块的正弦零点数等于 $\sqrt{\lambda_l}$ 乘该块光学长度再除以 $\pi$, 误差至多 $1$. 全部块相加等于 $l-1$, 故各块计数除以 $l$ 的极限是其光学长度占比. 中心整块长 $2q$, 由此在该邻域上 $p:\sqrt R w:q$ 恒定, 令 $R\downarrow1$ 得其值为 $p_0:w_0:q_0$.

于是该支与显式配置
$$
 (p,w,q)=\frac{(p_0,w_0/\sqrt R,q_0)}{2(p_0+w_0/\sqrt R+q_0)}
$$
在开区间相同. 此配置对所有有限 $R>1$ 内部且解析, 故由第 2 节及实解析恒等原理其残差对所有 $R>1$ 均为零. 原稿第 263-285 行的闭式给 $p_0>1/4,q_0<1/8$ (比较 $t_+$ 与 $1/2$, $t_-$ 与 $\cos^2(3\pi/8)$), 故
$q\le q_0/(2(p_0+q_0))<1/6$. 两段重层上分别取常数 $c_1,c_2$, 其余线性连接并在外端取零. 因 $p,q$ 一致远离零, 能量至多 $C(c_1^2+c_2^2)$, 质量至少 $Rw(c_1^2+c_2^2)$. 因 $Rw\to\infty$, 由极小极大公式得 $a=\lambda_2\to0$, 而 $b=\lambda_3\le9\pi^2$.

由反射, 单性和结点数, $u_2$ 在中心为零, $u_3$ 在中心导数为零. 记 $A=u_2'(1/2)\ne0$. 中心轻块的能量差为 $-2D$, 故 $b u_3(1/2)^2=A^2+2D$. 从中心传播到 $x_2$ 后残差为零给
$$
 A^2\sin^2(\sqrt a\,q)=(A^2+2D)\cos^2(\sqrt b\,q).
$$
除以 $A^2$ 后左边趋零, 右边因 $\sqrt b\,q$ 一致小于 $\pi/2$ 而有严格正下界, 矛盾. 因此局部支上确有某高模态在接口取零.

### 5. 替换第 562-564 行的数值范围

第 731-751 行的 $n=2$ 表只在所列采样点报告正的 $\det J$. SUP 从 $R=1.05$ 的 $1.38\times10^5$ 至 $R=100$ 的 $330$, INF 从 $R=1.05$ 的 $1.22\times10^5$ 至 $R=50$ 的 $0.123$, 后者 $R=100$ 两栏为空. 第 883-928 行是另一组历史记录, 不能据以填表或推出连续区间上的非退化. 第 714-720 行的聚类和中点测试限于候选, 不给精确根数或破缺扇区排除.

保留第 97-301 行结构与常密度分析, 第 321-489 行一致隔离与局部定理, 第 514-557 行条件分类, 第 592-689 行两类上确界极限, 第 874-881 行 Wronskian 界, 第 1018-1098 行全部精确零点的 G2 及条件推论. 盒类极值分类还用有限块与[恰 $2n$ 开关](../../docs/SL_gap_nge2_exact_2n_switches_proof.tex)的约化; 全部零点非退化 (ND) 仍为条件.

## Blocal-2 · 残差的局部可逆性与边界退化

[对称性侦察原稿](../../docs/SL_gap_nge2_symmetry_recon.tex) · [退修记录](../../reports/reaudit-20261215/Blocal.md)

固定 $n\ge2$ 和图案 SUP 或 INF, 沿用第 53-57, 75-78 行的升序域 $U$, 质量归一模态及 $F_j(R,x)=f(x_j)/\lambda_{n+1}$, $f=\lambda_nu_n^2-\lambda_{n+1}u_{n+1}^2$. 令 $P$ 为坐标反转. 保留第 98-116 行几何反射的微分与投影, 第 137-140 行的反射等谱, 第 157-165 行对称点的交叉块公式和列状态传播顺序, 第 180-196, 214-225 行原条件下的解析摘要和上确界极限.

### 1. 替换第 67-70, 126-128, 203-204 行, 限定第 88-93, 161, 166-168 行

历史随机侦察在 $n=2,\ldots,5$, $R=2,4,10$ 的两图案采样中各报告一类通过残差及中点筛选的近对称候选. 其余候选未通过筛选, 不由小残差或一次中点检验认定为精确驻点或零宽块. 对 $n=2$, [局部稿](../../docs/SL_gap_nge2_symmetry_local_proof.tex)第 731-751 行分支表在
$$
 R=1.05,1.2,1.5,2,3,4,6,10,20,50
$$
列有两图案的正行列式近似值, $R=100$ 仅有 SUP. SUP 首末记录为 $1.38\times10^5,330$, INF 为 $1.22\times10^5,0.123$ (末值在 $R=50$). 这些有限差分探针不推出连续区间定号或全体精确根上的 ND. G2 的依据改用[全部残差零点的紧性证明](../../docs/SL_G2_compactness_proof.md)第 27-149 行.

### 2. 替换第 205-213 行: 唯一零点不要求全局单射

对每个固定 $n$ 和图案, 在 $R>1$ 充分接近 $1$ 时, $F(R,\cdot)$ 在 $U$ 上**不是单射**. 事实上, $R=1$ 的唯一升序零点处 $D_xF$ 为可逆对角矩阵. 由局部解析支和连续性, 对上述任一固定 $R$, 支上根仍非退化. 逆函数定理给出其邻域 $V\Subset U$, 使 $F(R,V)$ 包含零的某个开球. 另一方面取 $x_j^{(k)}=j/k$, $1\le j\le2n$, $k>2n$. 这些点最终在 $V$ 外. 由 $|u_l(t)|^2\le t\int |u_l'|^2=t\lambda_l$ 及 $\lambda_l\le(l\pi)^2$,
$$
 |F_j(R,x^{(k)})|\le 2((n+1)\pi)^2j/k\to0.
$$
故最终每个这样的残差也由 $V$ 内一点取到. 两个配置不同, 而这不制造第二个零点.

重合的形式接口也不强迫 $f$ 有重根. 取
$$
 f_1(t)=2\pi^2\left[n^2\sin^2(n\pi t)-(n+1)^2\sin^2((n+1)\pi t)\right]
$$
的任一内部简单零点 $t_0$. 在闭单纯形令全部 $x_j=t_0$, 则仅首尾两块存活且密度相同, SUP 为常数 $c=1$, INF 为常数 $c=R$. 此时特征值及归一化模态分别缩放为常密度 $1$ 时的 $1/c$ 和 $1/\sqrt c$ 倍, 故 $f=f_1/c^2$. 所有残差均为零, 但 $f'(t_0)\ne0$. 甚至把转移矩阵公式解析延拓到零宽块时, 不能一概断言此点的残差 Jacobian 奇异: 在 $R=1$ 它为 $f_1'(t_0)I/\lambda_{n+1}$, 故对充分邻近的 $R>1$ 仍可逆.

G2 所排除的是从 $U$ 内**互异接口组成的精确零点列**逼近边界. 若两接口趋于同一内点, Rolle 定理在它们之间给出 $f_k'=0$ 的点, 配合 $C^1$ 收敛才会产生极限重根. 若接口趋于端点, 令 $a=\lambda_n,b=\lambda_{n+1}$, $A=u_n'(0)$, 由精确残差的能量差 $-2(b-a)$ 和统一射击展开得
$$
 f(t)/t^2=-(b-a)(A^2+2b)+O(t^2).
$$
沿紧参数区间中收敛的配置子列, 极限谱隙严格正, 右端在 $t\to0$ 时有负极限, 右边界用反射. 因此 G2 成立, 不必排除形式边界零点. 剩余问题是所有内部精确零点的非退化. 仅在对称根处可用 $J=-PJP$ 得 $\det J=(-1)^n\det A\det B$ 的交叉块化简, 不能先假设所有根都对称.

### 3. 补第 141-156 行: 密度平均的两个严格方向

撤回由有限样本排除一切对称化证明的推断. 以下仅否定 $\bar\rho=(\rho+\rho(1-\cdot))/2$ 对任意配置的统一谱隙比较. 取 $n=2,R=4$. 两条等宽材料串 $14$ 和 $411441$ 的反向逐位相加均为 $5$, 故平均后 $D_2=2\pi^2$. 令 $t=\sqrt\lambda/m$, $m$ 为串长, $h=\cos^2 t$. 对列状态 $(y,y'/\sqrt\lambda)^T$, 单块矩阵为
$$
 T_d=\begin{pmatrix}
 \cos(\sqrt d\,t)&\sin(\sqrt d\,t)/\sqrt d\\
 -\sqrt d\sin(\sqrt d\,t)&\cos(\sqrt d\,t)
 \end{pmatrix}.
$$
按从右到左的矩阵乘积 $T_{d_m}\cdots T_{d_1}$ 取 $(1,2)$ 元, 两个特征式依次为
$$
 \sin t(3h-1),\qquad
 \sin t(3h-1)(72h^3-108h^2+40h-1).
$$
令 $\alpha=\arccos(1/\sqrt3)$, 有 $3\pi/10<\alpha<5\pi/16$ (比较两端的余弦平方与 $1/3$). 第一串第二, 第三频率分别为 $2(\pi-\alpha),2\pi$, 所以 $D_2>2\pi^2$. 第二串三次因子在 $(0,1/3),(1/2,3/5),(3/5,1)$ 各有一根, 因各区间两端异号且次数为三. 从 $t=0$ 起 $h$ 递减, 所以第三频率为 $6\alpha<15\pi/8$, 第二频率大于 $5\pi/4$ (因 $\cos^2(5\pi/24)>3/5$). 于是 $D_2<125\pi^2/64<2\pi^2$.

合并同值相邻块, 第一串为 $14$, 第二串为 $4141$, 各为 $14141$ 及 $41414$ 的连续子串. 在任一目标图案中让其余块取趋零正宽, 原块按比例缩短填满余长, 即得恰四开关的内部配置. 密度及其反射平均都在 $L^1$ 收敛, 由能量空间算子范数估计及极小极大公式, 两个严格方向在各图案内均保留.
