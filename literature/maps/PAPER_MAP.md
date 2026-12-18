# Paper map (SL spectral optimization; canonical identity + role)

## 2026-11-20 文献更新与研究计划

[本轮笔记、可导入书目及来源清单](../absorption-20261120/README.md)区分全文、出版社预览和摘要, 并记录 11 月数学日报线索的复核。A11 优先研究收敛删项的准稀疏闭包; B4 优先把 \(n=2\) 有界反差的谱分离接到全部开关零点的覆盖。Sun (旧 L13) 的 \(S_1/S_2\) 定义和首隙存在性/切换预览已查明, §4 终刊仍待取得。

## 2026-09-23已核对的吸收批次

[13项来源指针表](../absorption-20260923/SOURCE_TABLE.md)是本批的实际阅读入口，含版本、命题、模型对应和不可推论范围；[P0–P4](../absorption-20260923/tasks/P0-P4.md)连接研究问题和工具。12项取得原文并定点阅读，L13为未完成模型核对的线索。L01为2025期刊，L06为2026预印本。

L02定位第二左定原问题；L01/L03/L04/L05连接谱框架、临界域、边界商和奇偶分解；L07/L08/L09连接无限删项与稳定相容近似；L10/L11连接移动界面与测度模型；L12/L13服务首对结果比较。L12的准确题名为 *The Two-Dimensional Eigenvalue Range and Extremal Eigenvalue Problems*，13(4)(1982),621–631；本轮已改活动TeX书目，旧PDF文件名`willner1983.pdf`只作为历史路径保留。

下方是此前文献登记，不表示本轮重新阅读或认证了所有论文。尤其“内容可从另一论文恢复”不能代替读取所引原定理；跨文献的extends关系和新颖性主张须回到明确假设重新核对。本文件是人可编辑文献地图，不是Blueprint canonical。

## 历史文献登记

Core ratio/gap line (Dirichlet string, box or bounded density classes):
- P-Keller1976: The minimum ratio of two eigenvalues, SIAM J. Appl. Math. 31 (1976),
  DOI 10.1137/0131042. Variational necessary conditions; inf ratio over box class.
- P-MW1976: Mahar-Willner, CPAM 29 (1976), DOI 10.1002/cpa.3160290505. Two-step
  extremal mechanism; lambda_2/lambda_1 max/min; periodic extension Lemmas 1-2.
- P-WM1982: Willner-Mahar, SIAM J. Math. Anal. 13 (1982), DOI 10.1137/0513040.
- P-Huang1999: Huang, eigenvalue ratio bounds, Proc. AMS / JMAA (1999).
- P-AB1993: Ashbaugh-Benguria, J. Diff. Eq. 103 (1993), DOI 10.1006/jdeq.1993.1047.
- P-Kiss2006: Kiss, Ann. Univ. Sci. Budapest (2006). Single-well/single-barrier n^2 bounds.
- P-Hedhly2021: arXiv:2111.01728 (single-well ratios); arXiv:2111.07719 (concave density).
- P-AEH2024: Ahrami-El Allali-Harrell, arXiv:2407.02459. Fundamental gap; Wronskian
  monotonicity of u_2/u_1 (Lemma 2.2 reused in O1).
- P-Cheng2010: Cheng-Kung-Law-Lian, CAMWA 60 (2010). Neumann 2nd-eigenvalue double-hole.

MDE / measure extremal line:
- P-Zhang2010: Zhang, Sci. China Math. 53 (2010); P-MZ2013: Meng-Zhang, JDE 254 (2013);
  P-WMZ2009: Wei-Meng-Zhang, JDE 247 (2009); P-CM2024: Chu-Meng, Math. Ann. 388 (2024),
  DOI 10.1007/s00208-022-02556-9.

2026 ratio/gap batch (paywalled; abstract or review level):
- P-Gan2026: Gan-Zheng-Li-Shao, MMAS 49 (2026), DOI 10.1002/mma.70611.
- P-LiAo2026: Li-Ao, JDE 476 (2026), DOI 10.1016/j.jde.2026.114478 (Neumann, MDE bridge).
- P-Xie2026: Xie-Jiang-Zhang, JDE 465 (2026), DOI 10.1016/j.jde.2026.114322 (inverse problems).

Left-definite / Krein-Sobolev line:
- P-JLQR2025: Jones-Littlejohn-Quintero Roba, Axioms 14 (2025) 115 (OA full text).
- P-LQR2025: Littlejohn-Quintero-Roba, OPSFA-16, Springer (2025), DOI 10.1007/978-3-031-90135-5_7
  (paywalled; content recovered via P-JLQR2025).

Relations: P-MW1976 extends P-Keller1976; P-WM1982 extends P-MW1976; P-Hedhly2021
specializes single-well classes; P-AEH2024 supplies the Wronskian lemma used in O1;
P-CM2024 generalizes ratio bounds to Camassa-Holm; DIR-1 results would extend all of
these to the gap functional on the box class.
