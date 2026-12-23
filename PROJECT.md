# BVE research (MRP-20260731-BVE-SL)

Sturm-Liouville 边值问题的长期研究成果仓库. 两条主线是左定空间/正交系与特征值比值/谱隙极值. 保存文献, 证明, 反例, 失败路线, 数值诊断和部分形式化.

## 文档职责

| 文件 | 职责 |
| --- | --- |
| [README](README.md), [English](README_EN.md) | 首次访问者的项目介绍与代表成果 |
| [问题地图](problems/map.md) | 问题编号, 当前适用范围, 依赖和缺口 |
| [现用文本](reports/closure-20261215/README.md), [首次复审](reports/reaudit-20261215/README.md) | 旧稿判定, 断点, 后继稿与可保留范围 |
| [旧图](research_map.md), [原研究导航](docs/research-guide.md) | 历史依赖, 原版证明与前置材料 |
| [项目理解](docs/PROJECT_UNDERSTANDING.md) | 数学理解, 直觉, 失败路线分析和人的批注 |
| [AGENTS](AGENTS.md) | 长期工作规则和简短维护摘要 |
| [当前接续](state/README.md), [current.json](state/current.json) | 人工续接入口与兼容的机器摘要; 历史任务不因旧 active 字段自动重启 |
| [研究记录](state/updates-202612.md), [reports](reports/) | 详细请求, 决定, 实际操作及对应证据; 保留日期语境 |

数学状态由当前问题地图汇总, 证明由实际来源承载; 本页不另维护逐轮成果清单. 数学证明, 独立审查, 软件测试, 各接收门禁, Lean 与发布分别核对.

## 物理布局与目录职责

[blueprint-project.json](blueprint-project.json) 是现行布局依据. [仓库说明](docs/repository-guide.md) 解释 docs, runs, research, blueprint, index 等目录及源/PDF关系; [归档规则](docs/archive-policy.md) 界定证据保护.

- `docs/` 保留专题稿和原有阅读版; 后继证明从 [替换表](reports/closure-20261215/README.md) 进入; `runs/` 与 `research/runs/` 保存各自时期的研究上下文与复现路径.
- `blueprint/` 承载 canonical 图, inventory, submissions 和接收历史. 操作使用已安装插件 gateway.
- `tools/` 保存当前可读工具卡; `index/tools.json` 是派生指针, `research/library/` 保存版本, 批注, 原文及审查/纠错证据. `knowledge/tools/` 是保留的旧管理布局位置, 当前为空. 三者不合并.
- `scripts/` 与 `misc/` 的推荐数值/证书接口见 [脚本导航](scripts/README.md); 历史实现保持原路径. `lean-proof/` 按[独立恢复步骤](formal/legacy-portable/README.md)使用, 新推导见 [Lean 入口](formal/README.md).

## 接手

先读 [AGENTS](AGENTS.md) 和 [当前接续](state/README.md), 再按问题进入证明与证据. 已有未提交进展, 冻结包和精确版本绑定优先保护. 根目录的 [Lake 配置](lakefile.toml) 只编译现用四个目标. 旧证明及退回原因不随替换而改写. 发布范围按当次授权和 [研究记录](state/updates-202612.md) 核对.
