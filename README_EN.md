# Sturm–Liouville Theory Research

[中文](README.md) · [Problem map](problems/README.md) · [Current versions](reports/closure-20261215/README.md) · [Lean](formal/README.md) · [Handoff](state/RESUME.md)

Which sparse polynomial systems remain complete after deletions in a genuine operator power domain? How large or small can adjacent eigenvalue ratios and gaps be for a string with bounded positive density?

## A worked example: the infimum is not a minimum

For a Dirichlet string with $0<a\le\rho\le b$ almost everywhere, every adjacent ratio is strictly above 1. The infimum over densities and indices is 1 and is not attained. A constant string already supplies an approximating sequence. Proving convergence for *each* fixed density uses spectral asymptotics.

[Proof of B2](results/B2/README.md) · [Limits of rate estimates](results/B2/steps.md) · [Lean source](research/artifacts/B2-20261215/lean/Main.lean) · [External premise](research/artifacts/B2-20261215/stage/sources/confirmation.md)

**Correction.** A smooth symmetric single-well density can have $\lambda_3/\lambda_2>9/4$. The [analytic counterexample](results/B2/single-well.md) addresses the all-index upper bound, not the first pair.

## A smaller twelfth gap

For $1\le\rho\le4$, an [explicit layered string](results/revisions/Gap12.md) gives $\lambda_{13}-\lambda_{12}<0.255933600$. This rules out the old entry 0.25593826 as a minimum. The [kernel certificate](research/artifacts/Corrections-20261215/lean/Gap.lean) covers the integer computations. The passage to solutions and their eigenvalue indices is analytic. Optimality remains open.

## Research lines

| Question | Start here | Scope |
| --- | --- | --- |
| Sparse polynomial systems | [Power domains](docs/SL_fractional_left_definite.tex) · [Independent review](reports/reaudit-20261215/Awindow.md) | Fixed $c>0$, $0\le s<7/2$. Check membership before density. |
| Deletions and constraints | [Full window](docs/SL_full_window_deletions_and_finite_constraints.md) · [Integer-order replacements](docs/SL_integer_left_definite_riesz_systems.md) | Filtering individual members is not projection or replacement. |
| Fixed-index ratios | [Balanced candidates](docs/SL_fixed_n_supremum.tex) · [Review](reports/reaudit-20261215/Bratio.md) | A candidate limit does not prove global optimality. |
| Gap extrema and symmetry | [First gap](results/revisions/First.md) · [Moving interfaces](results/revisions/Multi.md) | G2 does not settle higher-index nondegeneracy or global uniqueness. |

## Reuse

The [current map](problems/README.md) preserves the 27 problem identifiers. Consult the [file-by-file review](reports/reaudit-20261215/README.md) and [local corrections](results/ERRATA.md) before using an older proof. The [original map](research_map.md), [historical guide](docs/research-guide.md) and old Lean sources remain at their evidence-bound paths. Use the [replacement table](reports/closure-20261215/README.md) for all 26 returned manuscripts. The other 16 retain their stated review scope.

Run `lake build` from the repository root, then `lake env lean formal/Audit.lean`. Two of the [four roots](formal/README.md) have no project axioms. The other two each depend on a single identified spectral theorem.

See [repository layout](docs/repository-guide.md), [collaboration rules](AGENTS.md), [research tools](tools/README.md) and [scripts](scripts/README.md). Most detailed material is in Chinese. This project includes published results, collaborators' work and human–agent research; see the underlying sources for attribution. The workflow uses the [math research plugin](https://github.com/xsoc1/rigorous-open-math-research).
