# 局部 TeX 修补的独立数学复核

审查日期: 2026-10-22.

裁定: **CHANGES_REQUIRED**. 本次新增反例及主要速率修补的数学计算均通过. 唯一要求修改的是文末直接相关的“反函数渐近”知识点仍遗漏计数函数 O(1) 余项的适用前提, 见第 7 节. 这一退回不表示反例或下确界定理错误.

## 1. 输入身份及实际范围

仅读取以下两份冻结输入, 未读取研究工作区、项目 AGENTS、记忆、会话、旧批准或其他研究材料.

- `F:/tools/sl-inf-ratio-rate-20261022/review-input/before.tex`, 12992 bytes, 316 行. 实测 SHA256: `6bdd1a2992498568cf4d5f7d22bddf92c3433ce53a19ee9bc2d955f684a1b80b`.
- `F:/tools/sl-inf-ratio-rate-20261022/review-input/after.tex`, 14207 bytes, 344 行. 实测 SHA256: `247f027c8dadff4432bb2ac722ccdc569d0afc8242bf5ed7e1b329aba3002576`.

两份哈希均与委托值一致. 完整读取两份文件用于确定差异和直接语境, 用 `git diff --no-index` 确认局部改动. 该命令退出码 1 表示存在差异. 没有修改输入.

实质审查范围为 after.tex:102-143, 180-188, 303-307, 318-322, 以及这些段落直接依赖的 DD 边界、密度类、Weyl 主项、Prufer 定义和引用. 未把对旧段落的读取当作全文数学或文献复审.

## 2. 从分段 ODE 独立求全部正谱

取单位区间, rho=1 于左半, rho=4 于右半. 对 lambda>0 令 omega=sqrt(lambda), a=omega/2. 左端 DD 条件和初值归一化 u(0)=0, u'(0)=1 给出

\[
 u(x)=\frac{\sin(\omega x)}{\omega},\quad 0\le x\le\tfrac12.
\]

故接口值为 u(1/2)=sin(a)/omega, u'(1/2)=cos(a). 右段满足 u''+4 omega^2 u=0. 按 u,u' 连续, 令 t=x-1/2, 得

\[
 u(x)=\frac{\sin a}{\omega}\cos(2\omega t)
       +\frac{\cos a}{2\omega}\sin(2\omega t).
\]

在 x=1 时 t=1/2, 所以

\[
 u(1)=\frac{\sin a\cos(2a)+\tfrac12\cos a\sin(2a)}{\omega}
     =\frac{\sin a(3\cos^2a-1)}{\omega}.
\]

归一化、右段频率 2omega、导数匹配和分母均正确. 任意非零 DD 解的左端导数必非零, 否则由初值唯一性为零解; 因此缩放成此归一化不会漏掉任何特征值. 反过来, 此初值解的任意正参数右端零点都给出非零 DD 特征函数.

分母非零只适用于 omega>0. omega=0 时真实初值解是 u(x)=x, 不满足 u(1)=0, 所以不能把分子在 a=0 的零误计为特征值. 等价地, 上式在 omega=0 的可去极限为 1. 若还需排除非正特征值, 分部积分给出

\[
 \int_0^1 |u'|^2\,dx=\lambda\int_0^1\rho|u|^2\,dx,
\]

两积分对非零 DD 解皆为正, 故 lambda>0.

令 alpha=arccos(1/sqrt(3)). 因 1/sqrt(3)>1/2, 有 0<alpha<pi/3. 全部正 a 根是 kpi 和 kpi+alpha、(k+1)pi-alpha. 对每个 k>=0,

\[
 k\pi<k\pi+\alpha<(k+1)\pi-\alpha<(k+1)\pi.
\]

排除 a=0 后, 一基排序正是

\[
 \sqrt{\lambda_{3k}}=2k\pi\ (k\ge1),\qquad
 \sqrt{\lambda_{3k+1}}=2(k\pi+\alpha),\qquad
 \sqrt{\lambda_{3k+2}}=2((k+1)\pi-\alpha)\ (k\ge0).
\]

不存在重根或漏根: 在 a=kpi 处分子导数为 2(-1)^k; 在 cos^2(a)=1/3 处分子导数为 -4cos(a), 均非零. after.tex:114-129 通过.

## 3. 比值首项和特征值余项反例

沿 n=3k,

\[
 \frac{\lambda_{n+1}}{\lambda_n}-1
  =\frac{(k\pi+\alpha)^2}{k^2\pi^2}-1
  =\frac{2\alpha}{k\pi}+\frac{\alpha^2}{k^2\pi^2},
\]

因此

\[
 n\left(\frac{\lambda_{n+1}}{\lambda_n}-1\right)
 =\frac{6\alpha}{\pi}+\frac{3\alpha^2}{k\pi^2}
 \longrightarrow\frac{6\alpha}{\pi}.
\]

由于 alpha<pi/3, 该极限严格小于 2. 浮点算术仅核对文中的十进制近似: alpha约为0.9553166181245092, 6alpha/pi约为1.824520343908178. 不等于2的结论来自严格不等式, 不依赖浮点输出.

这里 L_rho=1/2+2/2=3/2. 直接展开得

\[
\begin{aligned}
 \lambda_{3k+1}-\left(\frac{(3k+1)\pi}{L_\rho}\right)^2
 &=4(k\pi+\alpha)^2-4\pi^2(k+1/3)^2\\
 &=8k\pi(\alpha-\pi/3)+4(\alpha^2-\pi^2/9).
\end{aligned}
\]

线性系数严格为负, 因而偏差无界, 不是 O(1). 若比值普遍具有 2/n+O(n^-2) 展开, 则乘 n 后沿任何子列都应趋于2, 与上述子列矛盾. 两项反证都成立. after.tex:130-142 通过.

## 4. 相邻间距的直接引用

同一子列上

\[
 \lambda_{3k+1}-\lambda_{3k}=8k\pi\alpha+4\alpha^2.
\]

拟议 Weyl 差分表达式为

\[
 (2n+1)\frac{\pi^2}{L_\rho^2}
  =(6k+1)\frac{4\pi^2}{9}.
\]

故二者之比趋于 3alpha/pi, 严格小于1, 数值约0.912260171954089. 因此仅将 Weyl 主项相减来断言该间距等价式确实无效. after.tex:303-307 与新注的相互引用准确, 通过.

## 5. 计数误差、谱误差及相角知识点

固定一个有限分段常数密度, 记 b=pi/L_rho>0. 若

\[
 N(\lambda)=\frac{\sqrt\lambda}{b}+O(1),
\]

在简单谱的 lambda_n 处 N(lambda_n)=n, 得 sqrt(lambda_n)=bn+e_n, 其中 e_n=O(1). 平方即

\[
 \lambda_n=b^2n^2+O(n)
 =b^2n^2(1+O(1/n)).
\]

又 sqrt(lambda_(n+1))-sqrt(lambda_n)=b+e_(n+1)-e_n=O(1), 两个平方根之和为 O(n). 于是 lambda_(n+1)-lambda_n=O(n), 除以 lambda_n~b^2n^2, 得相邻比值减1为 O(1/n). 此推导不需要假定 e_(n+1)-e_n 趋于0, 因而不能确定首项系数为2. after.tex:103-112 和180-188 的推论正确, 常数依固定密度的限制也正确.

对于相角, 取向量 (y'/sqrt(lambda rho), y)=r(cos(phi),sin(phi)). 常数段内由 ODE 得 r'=0, phi'=sqrt(lambda rho). 在密度从 rho_- 跳到 rho_+ 的接口, u,u' 连续使该向量的第一坐标乘以正数 sqrt(rho_-/rho_+), 第二坐标不变. 可选择保留象限的角度提升, 每次跳角绝对值小于 pi/2, 从而当然不超过 pi; 该界与 lambda 无关. 各段角增长相加后得到计数函数 O(1) 误差的路线与本次知识点一致. after.tex:318-320 删除了对一般密度不适用的未加条件微分式, 改为常数段内的精确式及接口处理, 是正确修补.

对一般允许密度, 本次沿用的 Weyl 主项只有 lambda_n=b^2n^2(1+o(1)). 将 n 与 n+1 的主项相除确实推出相邻比值趋于1, 但这项信息本身不产生 O(1/n) 定量误差. 本报告未复证一般 L-infinity Weyl 定理或其文献适用条件.

## 6. 主结论、范围及直接引用

DD 条件和原允许类 P(a,A) 在改动中保持. 新反例只在有限分段常数子类中否定更强的普遍余项, 没有把主定理改为只对更光滑密度成立. 每一固定 rho 的简单正谱给出相邻比值严格大于1, 原 Weyl 主项给出趋于1, 因而固定 rho 的全序列下确界为1, 再对 rho 取下确界仍为1, 且没有任何有限 n,rho 达到1. 局部修补没有破坏这一论证.

没有把新增反例、速率或间距结论扩张到 ND. 原有 Neumann 关系条目没有改动, 本报告不审查或批准那个独立条目.

实际扫描 after.tex 的标签和引用: 4个标签, 6次 ref, 无重复标签或未定义 ref. 新标签 rem:jump-rate 唯一存在, 两处直接使用均指向本次反例. 编号 equation 共5处, 新增公式全用非编号展示, 所以保留的“(4)”仍指 Weyl 计数函数式. 此为源码层引用核对, 不是 TeX 编译或 PDF 验收.

## 7. 唯一要求修正的范围遗漏

**after.tex:321-322, “反函数渐近”知识点.** 该项仍写“由 N(lambda_n)=n 反解 lambda_n=(npi/L_rho)^2(1+O(1/n))”, 没有声明计数函数 O(1) 余项或有限分段常数的前提. N(lambda_n)=n 本身只是编号恒等式. 在同一知识列表中上一条 Weyl 项涵盖一般允许密度时, 不能把所需更强前提留给读者推测. 此处正是本次速率修补直接涉及的残留范围遗漏.

这不是宣称已构造某个允许密度违反 O(1/n), 而是指出现有依据不足以推出该条的无条件表述. 例如仅在抽象严格增序列层面, lambda_n=(n+sqrt(n))^2 也满足 N(lambda)~sqrt(lambda) 以及 N(lambda_n)=n, 其相对谱误差却为2/sqrt(n)+1/n, 不是 O(1/n). 此例只检验逻辑推论, 不充当加权弦密度反例.

最小修正为替换该知识点:

```tex
\item[反函数渐近] 对有限分段常数密度, 由
    $N(\lambda)=L_\rho\sqrt\lambda/\pi+O(1)$ 及 $N(\lambda_n)=n$ 得
    $\lambda_n=(n\pi/L_\rho)^2(1+O(1/n))$.
```

也可明写“在已知上述计数函数 O(1) 余项的情形下”. 若愿并列一般情形, 写其 Weyl 主项仅推出相对 o(1) 及相邻比值趋于1即可. 不需要修改主证明或新增正则性假设.

除这一适用范围限定外, 本次所审局部修补没有其他必须修改项. 当前冻结 after.tex 的裁定仍为 CHANGES_REQUIRED; 对未来改版的批准应绑定其新字节, 本报告不预先批准尚未读取的版本.

## 8. 验证方法和未做检查

已做: 两输入 SHA256、完整源码读取、局部 diff、从真实 ODE 与接口条件的解析推导、正谱完整排序与零参数排除、三个渐近比较的精确代数核对、有限/一般密度余项层次核对、直接标签及编号引用检查. 仅对两个严格导出常数使用基本浮点算术核对十进制近似.

未做: Lean、工具库接收、独立 receiver 接收、TeX 编译、PDF 排版验收、旧数值表重算、原脚本执行、文献检索或原论文核读、一般 L-infinity Weyl 定理重证、全文旧结果重审、ND/原 Neumann 条目审查. 未运行大规模旧扫描, 未进入或修改实际研究工作区. 这些未做项目不计为通过.