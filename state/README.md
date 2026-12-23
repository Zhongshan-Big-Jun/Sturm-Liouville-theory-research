# 研究接续 · 2026-12-23

[现行问题地图](../problems/map.md) · [研究综述](../docs/survey-github.md) · [定量逼近](../results/krein-approximation/README.md) · [机器摘要](current.json)

## 从哪一条证明接手

A13–A15 在第二左定空间讨论三种不同的有限维问题. 各篇定理 1 来自讲义 v1.0.1, 定理 2 来自同日的未刊报告. 六条命题各有[陈述、原件与独立全文复核](../reports/krein-approximation-20261223/README.md). 记号、算子域、谱排序与支撑变换见[共同模型](../results/krein-approximation/model.md).

- [A13 与 A13-Limit](../results/krein-approximation/A13.md). 若要找 $0<\delta<5/2$ 的首项常数, 先看第 5 节: 频率在 $\sqrt N$ 附近的余项已不能忽略, 只保留第一缺项不够.
- [A14 与 A14-Window](../results/krein-approximation/A14.md). 若要判断末段窗口是否最优, 第 5 节只能给出至少一个见证列. 第 4 节构造的好列可以彼此很远, 没有给出长串连续好列.
- [A15 与 A15-Threshold](../results/krein-approximation/A15.md). 若要估计收敛速度, 第 5 节从紧性取子列后才选择光滑逼近. 需要对整组受约束目标给出一致估计, 尤其是 $\alpha=1/\pi$.

这些是相应论证尚未回答的问题. [收敛型删项后的闭包](../problems/routes/deletions.md)、[一般约束](../problems/routes/constraints.md)、[固定指标比值](../problems/routes/ratios.md)、[高阶谱隙](../problems/routes/gaps.md)和[第十二谱隙](../problems/routes/gap12.md)仍按各自的条件研究. 有界反差下的跳点分离不代替非退化或延拓.

## 版本与证据

- [现用版本表](../reports/closure-20261215/README.md)仍只处理原 42 稿. [12 月 15 日接续](RESUME.md)与[当日问题表](../problems/README.md)保留原版本. 研究原件由 [MathDesk 命题清单](claims.json)定位; 例如用 `mathdesk result . --evidence A14-Window` 查看审阅依据.
- [当前 Lean 入口](../formal/README.md)仍是仓库根目录的四项. 第十二谱隙的整数证书与实射击的编号、B2 的增长输入与一般可测密度模型, 分别还需核对连接步骤. 六条新结论属于解析研究稿.
- [旧 Lean 恢复说明](../formal/legacy-portable/README.md)与[旧研究记录](../reports/legacy-20261223/README.md)供定位早期来源. 旧全量任务已退役. [本次决策记录](updates-202612.md).
