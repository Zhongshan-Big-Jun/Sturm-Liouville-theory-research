# 独立数学局部审查报告

审查日期: 2026-10-22.

裁定: **APPROVED_FOR_SCOPED_REPAIR**.

本裁定仅覆盖两份冻结文件之间本次修订的数学义务: 跳跃密度下的特征值余项和相邻比值速度, 显式两段反例, 相邻间距警示, 以及末尾相角/反函数渐近知识点. 未发现这些义务内需要退回的数学问题.

## 1. 输入身份与实际阅读范围

唯一读取的外部输入:

- F:/tools/sl-inf-ratio-rate-20261022/review-input-v2/before.tex, 全文第 1-316 行.
  SHA256: 6bdd1a2992498568cf4d5f7d22bddf92c3433ce53a19ee9bc2d955f684a1b80b.
- F:/tools/sl-inf-ratio-rate-20261022/review-input-v2/after.tex, 全文第 1-346 行.
  SHA256: 5134cbbc2d4c8a6b46fcdc922fc60cb42ee8908293dc7834ecbc790b7e826ad3.

两项均以 PowerShell Get-FileHash -Algorithm SHA256 实际核对, 与派发值一致. 仅为定位本次改动而读取全文; 未重新验算其中旧数值表. 未进入或读取实际研究目录, AGENTS 文件, 记忆, 作者会话或前轮回执. 本报告由当前审查独立推导, 不以既有证明/状态标签作为证据.

实际核对的修订位置:

- after.tex:102-143, 收敛速度界与显式反例.
- after.tex:180-188, 计数函数余项的反解.
- after.tex:303-307, 相邻间距结论的纠正.
- after.tex:318-324, 相角与反函数渐近知识点.

同时读取其直接依赖: 原密度类与一基简单谱约定, 主定理和证明, Weyl 主项的声明, 有限分段常数相角计数论证, 相关内部标签.

## 2. 从界面条件独立推导特征方程

取单位区间, 左半 $\rho=1$, 右半 $\rho=4$, 两端 Dirichlet, 界面处 $u,u'$ 连续. 令 $\omega=\sqrt{\lambda}>0$, $a=\omega/2$.

任一非零 Dirichlet 特征函数满足 $u'(0)\ne0$, 因而可归一化为 $u(0)=0,u'(0)=1$. 左半初值解为

\[
u(x)=\frac{\sin(\omega x)}{\omega},\qquad
u(1/2)=\frac{\sin a}{\omega},\qquad u'(1/2)=\cos a.
\]

右半令 $t=x-1/2$. 用上述连续初值求解 $u''+4\omega^2u=0$ 得

\[
u(1/2+t)=\frac{\sin a}{\omega}\cos(2\omega t)
+\frac{\cos a}{2\omega}\sin(2\omega t).
\]

所以

\[
u(1)=\frac{\sin a\cos(2a)+\tfrac12\cos a\sin(2a)}{\omega}
=\frac{\sin a(3\cos^2a-1)}{\omega}.
\]

此推导只用指定方程、左右密度和 $u,u'$ 连续, 与 after.tex:118-119 一致. 在 $\omega>0$ 上分母不为零, 所以正特征参数恰为分子全部正根.

零参数不能由分子在 $a=0$ 处为零而加入谱. 在 $\lambda=0$ 时归一化初值解为 $u(x)=x$, 故 $u(1)=1$. 另外, 对任一非零 DD 特征函数分部积分, 界面项因 $u,u'$ 连续抵消, 得

\[
\lambda\int_0^1\rho|u|^2\,dx=\int_0^1|u'|^2\,dx>0.
\]

因此不存在非正特征值, 上述正根枚举覆盖本例全部谱.

## 3. 全部正根与一基排序

令 $\alpha=\arccos(1/\sqrt3)$. 因余弦在 $(0,\pi)$ 严格下降, 且 $1/2<1/\sqrt3<1$, 有 $0<\alpha<\pi/3$.

分子为零当且仅当 $\sin a=0$ 或 $\cos^2a=1/3$. 在每个区间 $(k\pi,(k+1)\pi]$, $k\ge0$, 全部根依次是

\[
k\pi+\alpha,\qquad (k+1)\pi-\alpha,\qquad(k+1)\pi.
\]

顺序严格, 两个因子不共根, 没有其他正根. $\omega=2a$ 且 $\lambda=\omega^2$ 均严格保序. 因此一基谱为

\[
\sqrt{\lambda_{3k}}=2k\pi\quad(k\ge1),
\]
\[
\sqrt{\lambda_{3k+1}}=2(k\pi+\alpha),\qquad
\sqrt{\lambda_{3k+2}}=2((k+1)\pi-\alpha)\quad(k\ge0).
\]

这核实了 after.tex:124-129 的索引、取值范围与零根排除. 不存在把 $k=0$ 的第一族误当作 $\lambda_0$ 或 $\lambda_1$ 的情形.

## 4. 两个被纠正展开的解析反例

沿 $n=3k$, $k\ge1$,

\[
\frac{\lambda_{3k+1}}{\lambda_{3k}}-1
=\frac{2\alpha}{k\pi}+\frac{\alpha^2}{k^2\pi^2},
\]
\[
3k\left(\frac{\lambda_{3k+1}}{\lambda_{3k}}-1\right)
=\frac{6\alpha}{\pi}+\frac{3\alpha^2}{k\pi^2}
\longrightarrow\frac{6\alpha}{\pi}.
\]

严格不等式 $\alpha<\pi/3$ 已说明此极限小于 $2$. 因而本例不可能满足 $2/n+O(n^{-2})$ 的相邻比值展开. 独立浮点近似为 $6\alpha/\pi=1.824520343908178$, 与修订稿的 1.82452 一致; 该小数只作显示核对, 反证依靠精确式与严格不等式.

本例的光学长度为

\[
L_\rho=\tfrac12\sqrt1+\tfrac12\sqrt4=\tfrac32.
\]

直接展开, 而非仅比较阶数, 得

\[
\begin{aligned}
\lambda_{3k+1}
-\left(\frac{(3k+1)\pi}{L_\rho}\right)^2
&=4(k\pi+\alpha)^2-4(k\pi+\pi/3)^2\\
&=8k\pi(\alpha-\pi/3)+4(\alpha^2-\pi^2/9).
\end{aligned}
\]

线性项的系数严格非零, 故余项不是 $O(1)$. after.tex:138-142 正确. 这是 $\mathcal P(1,4)$ 中的一个固定跳跃密度, 足以否定原先面向允许跳跃密度的普遍断言; 修订稿没有声称每一个跳跃密度都必须违反该展开.

## 5. 有限分段常数的正确余项链与一般类的边界

对有限分段常数密度, 在第 $i$ 段令 $q_i=\sqrt{\lambda\rho_i}>0$, 使用向量

\[
(u,u'/q_i)=r(\sin\varphi,\cos\varphi)
\]

定义相角的提升. 段内 $r'=0,\varphi'=q_i$. 界面处该向量的第二坐标只乘以正数 $q_-/q_+$, 两坐标符号及所在象限保持. 因而可选取保持零点计数的相角提升, 每次界面相角改变量有与 $\lambda$ 无关的绝对界; 使用原引理的 $\pi$ 界已足够. 这也覆盖某个坐标为零时的界面, 不需要在零坐标处分除.

有限段求和给出

\[
\varphi(L)=\sqrt\lambda L_\rho+O(1).
\]

配合本文件的简单一基 DD 谱与振荡计数, 有
$N(\lambda)=\lfloor\varphi(L)/\pi\rfloor
=\sqrt\lambda L_\rho/\pi+O(1)$.
因此 $N(\lambda_n)=n$ 可用于反解. 写 $c=\pi/L_\rho>0$, 得

\[
\sqrt{\lambda_n}=cn+O(1),\qquad
\lambda_n=c^2n^2+E_n,\quad E_n=O(n).
\]

这恰好给出

\[
\frac{\lambda_{n+1}}{\lambda_n}-1
=\frac{c^2(2n+1)+E_{n+1}-E_n}{c^2n^2+E_n}
=O(1/n).
\]

不能仅由 $E_n=O(n)$ 将 $E_{n+1}-E_n$ 当作 $O(1)$ 或 $o(n)$, 因而不能恢复普遍的 $2/n$ 首项. after.tex:105-112 与 180-188 采用的层级正确. 所有常数针对固定密度; 修订没有增加关于整个密度类的一致速度断言.

对原一般 $\rho\in\mathcal P(a,A)$, 在本次不重审的 Weyl 主项前提下, 令
$\lambda_n=c^2n^2(1+\varepsilon_n)$, $\varepsilon_n\to0$. 则

\[
\frac{\lambda_{n+1}}{\lambda_n}
=\left(\frac{n+1}{n}\right)^2
\frac{1+\varepsilon_{n+1}}{1+\varepsilon_n}\to1.
\]

此推理不需要可量化的差分余项. 修订仅保留这一结论, 没有把有限分段常数的 $O(1/n)$ 速度推广到一般密度类.

## 6. 相邻间距的独立核对

仍沿 $n=3k$,

\[
\lambda_{3k+1}-\lambda_{3k}=8k\pi\alpha+4\alpha^2.
\]

待比较的 Weyl 主项之差为

\[
(2n+1)\pi^2/L_\rho^2=(6k+1)\,4\pi^2/9.
\]

因此

\[
\frac{\lambda_{3k+1}-\lambda_{3k}}
{(6k+1)\pi^2/L_\rho^2}
=\frac{18k\pi\alpha+9\alpha^2}{(6k+1)\pi^2}
\longrightarrow\frac{3\alpha}{\pi}\ne1.
\]

其独立显示近似为 $0.912260171954089$. after.tex:303-307 的反例指向与极限系数正确. 仅由 $\lambda_n\sim c^2n^2$ 相减得到间距 $\sim c^2(2n+1)$ 的推理不成立, 因为两项余项之差未被控制到 $o(n)$. 即使已有 $O(n)$ 特征值余项, 其差分仍可处于间距主项的同一阶. 修订已删除该错误推论.

## 7. 内部前提、末尾知识点与主结论保持

- after.tex:318-320 的相角知识点正确限定在逐段常数密度, 只在每个常数段内使用精确相角导数, 并单独处理界面跳变. 没有继续使用旧稿末尾未经这里假设支持的统一相角余项公式.
- after.tex:321-324 的反函数知识点明确区分有限分段常数的计数 $O(1)$ 余项和一般原密度类的 Weyl 主项. $N(\lambda_n)=n$ 与文内一基、单重 DD 谱约定一致.
- 新注的有限分段常数余项依赖下节相同范围的计数论证; 引用没有把前提放宽为任意 $L^\infty$ 密度.
- 主定理及其证明位于 before.tex 与 after.tex 的相同开头部分. 实际文本比较显示, 从文件开头至收敛速度注之前的前缀完全相同. 因而原主定理、严格大于 1、固定密度比值趋于 1 以及下确界不达到的证明完整保留.
- 两份输入的编号 equation 环境均为 5 个. 新反例使用非编号显示公式, 未改变原 Weyl 计数公式的 (4) 号. 新标签 rem:jump-rate 存在且被相邻间距段正确引用. thm:inf, thm:weyl 与 lem:prufer 的直接引用范围相符.
- 在原一般 Weyl 主项与简单正 DD 谱前提下, 主定理的逻辑不依赖被撤回的速度或间距展开. 本次修补没有弱化其密度类或改动其结论.

## 8. 未做检查与裁定范围

未检索或核验一般 $L^\infty/L^1$ Weyl 文献定理及其原始参考文献; 未重审 Neumann/ND 或其他开放问题; 未重算旧数值表及相应脚本; 未编译 TeX; 未运行 Lean、旧扫描、工具库 receiver 或 canonical 操作. 无软件测试、机器精确核验、编译接收、工具库接收或整篇文档数学验收之声明.

本次实际证据为两份冻结输入的 SHA256 核对、受限文本读取/比较及上述独立解析推导. 小数为 JavaScript Math 的独立显示计算, 不是计算机辅助证明.

**最终裁定: APPROVED_FOR_SCOPED_REPAIR.** 指定范围内反例、全部正根和排序、零参数排除、两项错误余项的撤回、间距反例、余项层级及末尾知识点均正确.