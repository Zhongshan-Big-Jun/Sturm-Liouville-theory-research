# 当前接续 · BVE 重构与复审

2026-12-15 · [问题地图](../problems/README.md) · [现用文本](../reports/closure-20261215/README.md) · [Lean](../formal/README.md) · [机器摘要](current.json)

## 从哪里接手

- **查证旧结论.** [逐稿表](../reports/closure-20261215/coverage.tsv) 覆盖 42 份专题稿和综述. 16 份按首次审阅范围用原稿, 26 份按指定段落替换. 退回记录保留. 对照行号按 TeX / Markdown 源, 不按旧 PDF.
- **核验形式化.** 根目录 `lake build`, 然后 `lake env lean formal/Audit.lean`. B2 和单阱反例各有一项外部谱论输入. 三项局部更正的合取与第十二谱隙整数证书无项目公理. 其余解析稿不能按形式化成果引用.
- **选研究方向.** [第十二谱隙](../results/revisions/Gap12.md) 已给出优于旧表的严格上界, 最小值未知. [跳点变分](../results/revisions/Multi.md) 已改用质量型. 高指标对称性仍需 ND/G1. A3 一般约束、A11 收敛侧闭包和 B3 全局最优仍开放.

## 下一项有价值的核验

把整数外包的正确性连接到实传输矩阵、射击根和计数, 才能把第十二谱隙的解析上界纳入 Lean. 另可从旧源码的 Weighted 分支比较全局可测代表与 a.e. 密度、复解与实解的精确合同, 尝试替换 B2 的外部前提. 这些是研究建议, 不自动重启退役任务.

## 恢复

本机恢复目录为 `F:/tools/bve-rebuild-20261215/`. 本机改版前快照与本轮整合前快照分别位于 `docs/history/rebuild-20261215/` 和 `docs/history/release-20261215/`. 原生审查转录、原文摘录、构建缓存备份与旧任务树不随公开核验摘要分发. [公开历史源码](../formal/legacy-sources.zip) 仅供追溯和移植. [会话日志](AGENTS_SESSION_LOG.md) 记录决定和操作. 发布以 Git 历史和远端 main 为准.
