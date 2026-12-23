# 在独立目录恢复旧 Lean 工作稿

[原始归档](../legacy-sources.zip) · [原文件索引](../legacy.tsv) · [声明与限制](notes.md) · [现行四项核验](../README.md)

仓库顶层的 `lake build` 与这批工作稿相互独立. 要读旧稿, 从仓库根目录把归档解到**新的空目录**, 补入下列五份源和[更新的 Lake 配置](lakefile.lean). 原归档不变. 请勿将归档展开到当前仓库的 `lean-proof/`: 该目录只保留了部分历史原件.

## 恢复和编译

需要 Lean / Lake 4.31.0. 解包目录中的 `lean-toolchain` 和 `lake-manifest.json` 已指定编译器和 mathlib 版本. 在类 Unix 系统上:

~~~sh
work=$(mktemp -d) &&
unzip -q formal/legacy-sources.zip -d "$work" &&
cp formal/legacy-portable/SL/Analysis/*.lean "$work/lean-proof/SL/Analysis/" &&
cp formal/legacy-portable/lakefile.lean "$work/lean-proof/" &&
cd "$work/lean-proof"
~~~

Windows PowerShell:

~~~powershell
$work = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString('N'))
Expand-Archive -LiteralPath formal/legacy-sources.zip -DestinationPath $work
Copy-Item formal/legacy-portable/SL/Analysis/*.lean (Join-Path $work 'lean-proof/SL/Analysis')
Copy-Item -LiteralPath formal/legacy-portable/lakefile.lean -Destination (Join-Path $work 'lean-proof')
Set-Location -LiteralPath (Join-Path $work 'lean-proof')
~~~

以下命令在恢复出的目录执行. 首次使用可运行 `lake exe cache get` 取得 mathlib 缓存. 不需要原工作机的 `.olean` 文件.

~~~sh
lake query +SLOriginalPolynomialGramImports:imports
lake build +SL.Analysis.LegendreRecurrence
lake build SLLegendreClosedIdentityRoot SLOriginalPolynomialGram SLOriginalKreinPolynomialSourceRoot
lake build SLVerified SLDrafts
~~~

第一条应列出 `SL.Analysis.LegendreRecurrence` 和 `SLOriginalPolynomialGramFineTacticImports`. 后三条分别检查递推、依赖这条递推的多项式入口、旧默认入口与草稿. `SLDrafts` 引用 `SL.Drafts.B3GeneralAlternatingChebyshev_Scaffold`; 原同题旧文件仍在归档内, 不属于活动模块. 脚手架保留 `sorry` 等未完成处, 可编译不等于这些命题已证明.

## 为什么要加五份源

两个入口 `SLLegendreClosedSourceImports` 和 `SLOriginalPolynomialGramImports` 直接导入递推文件; 如果只补这一份, 下一步还会缺少归一化和基的定义. 下表按依赖顺序列出归档之外的五个原模块. 它们取自先前整数阶 Riesz 比对所用的输入, 已逐一与另存的复审输入对照. 除 mathlib 等外部依赖外, 它们只需表内的前置文件.

| 原模块 | 使用的本地模块 |
| --- | --- |
| [LegendreRodrigues](SL/Analysis/LegendreRodrigues.lean) | 无 |
| [LegendreOrthogonality](SL/Analysis/LegendreOrthogonality.lean) | Rodrigues |
| [LegendrePolynomialBasis](SL/Analysis/LegendrePolynomialBasis.lean) | Rodrigues |
| [LegendreNormalization](SL/Analysis/LegendreNormalization.lean) | Orthogonality |
| [LegendreRecurrence](SL/Analysis/LegendreRecurrence.lean) | Normalization, PolynomialBasis |

另有 37 个顶层辅助模块位于 `SL` 命名空间以外, 原归档虽有文件, Lake 却无法按名称找到它们. 配置中新增的 `SLLegacyImports` 只把它们登记为构建目标. 原有库名与默认入口 `SLVerified` 保持不变. [当时采用的配置](../../lean-proof/lakefile.lean)与压缩包中的原件逐字节一致, 仍供查历史版本. 实际恢复时用本目录下的配置, 无需历史迁移清单或工作机目录.

## 核对范围

从独立目录恢复后, 318 份旧源与 5 份补充源中, 322 份列入构建图, 1 份原 B3 脚手架仅供对照. 逐模块用 Lake 查询导入, 得到 479 条库内直接依赖. 这是模块解析检查, 不代表整库已编译.

在 Lean 4.31.0 下, 从空的项目输出目录出发, 按依赖顺序用 `lean -j2 -o` 编译了上述六个入口合计 53 个模块. 它们全部生成了 `.olean`. 在另一份从公开文件恢复的目录中, 又用 Lake 实际构建了 `+SL.Analysis.LegendreRecurrence` 和 `SLOriginalPolynomialGram`, 两个目标均成功. 外部九个包复用了与依赖锁提交逐一相符的缓存. 草稿依赖中有 11 个模块报告 `sorry` 警告. 本次没有重做整个旧仓的数学验收.

如需了解原题、退回原因和后续版本, 参阅[旧记录导读](../../reports/legacy-20261223/README.md). 原始机器路径、会话身份与运行缓存不参与复现.
