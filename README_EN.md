# Sturm–Liouville boundary value problems

[中文](README.md) · [Problem map](problems/map.md) · [Survey](docs/survey-github.md) · [Manuscripts and corrections](docs/manuscript-guide.md) · [Lean coverage](formal/README.md)

Which polynomials can we delete without losing density in a left-definite space? For a string with fixed ends and density between two positive bounds, which distributions of mass maximize or minimize adjacent eigenvalue ratios and gaps?

## Three starting points

- **Polynomial approximation.** For the coupled boundary conditions defining $K_c$ here ($c>0$), the original polynomial family lies in $D(K_c^{s/2})$ and has dense linear span exactly when $0\le s<7/2$. At the threshold some members already fall outside the domain. [Definition and proof](docs/SL_fractional_left_definite.tex) · [Analytic review](reports/reaudit-20261215/Awindow.md)
- **Constrained approximation.** In the second left-definite space, require both targets and degree $\le M+1$ trial polynomials to vanish at $\lfloor\alpha M\rfloor$ equally spaced nodes including both ends of $[-1,0]$. For fixed $0<\alpha<1$, the worst error on each smoother unit ball tends to zero exactly when $\alpha\le1/\pi$. [A13–A15: thinning, basis changes and sampling](results/krein-approximation/README.md) · [Analytic reviews](reports/krein-approximation-20261223/README.md)
- **Eigenvalue ratios.** Even a smooth symmetric single-well density can give $\lambda_3/\lambda_2>9/4$. This rules out a constant-density upper bound for all adjacent pairs. It does not address the first pair. [Counterexample](results/B2/single-well.md) · [External first-variation theorem used in Lean](research/artifacts/Well-20261215/citation.json)

## Verification and contributions

Run `lake build` at the repository root, then `lake env lean formal/Audit.lean` to inspect the axiom dependencies of four theorems. The [verification guide](formal/README.md) identifies two results that use external spectral inputs and the steps that still require a written proof.

For questions, open an issue with the statement and source location. For corrections, submit a draft PR from a separate branch explaining the hypotheses, changes and verification scope. [Contributing](AGENTS.md) · [Repository guide](docs/repository-guide.md) · [Legacy sources](formal/legacy-portable/README.md). Most proofs are in Chinese.
