# 跳跃密度下的相邻比值: 为什么须修订速率

[修订后的 TeX](../../../docs/SL_inf_ratio_proof.tex) · [本次排印本](SL_inf_ratio_proof.repaired.pdf) · [原稿快照](../../../docs/history/inf-ratio-rate-20261022/SL_inf_ratio_proof.pre-repair.tex) · [分层弦的解析证明](../../../results/B2/steps.md)

固定正有界密度的 Weyl 主项蕴含相邻特征值比值趋于 $1$, 不能单由此给出余项的阶. 有限分层时可得 $1+O(1/n)$, 但 $1+2/n+o(1/n)$ 未必成立. 取左右半弦密度分别为 $1,4$, 沿 $n=3k$ 的子列即可看出区别.

## 比较两次审阅

- [第一次](review-v1-CHANGES_REQUIRED.md)针对[中间稿](review-v1-input.tex). [普通计算](v1-checks-normal.json)与[优化模式计算](v1-checks-optimized.json)只属于这个版本.
- [第二次](review-v2-APPROVED.md)针对上方修订稿, 通过范围仅限速率修正. [调用记录摘录](native-review-records.json)是协调者的记录, 不替代独立的形式化验收. [旧绑定范围](binding-impact.json)说明哪些旧回执不能沿用.

[核算程序](checks.py)及[普通](checks-normal.json)、[优化模式](checks-optimized.json)的既有输出可用于检查两层弦的代数和数值. [公开原件清单](published-files.json)取自原始版本记录, 不含机器路径、编译日志和启动环境. 审阅中列出的工作目录是当时的位置, 原稿、中间稿和终稿以上方链接为准.
