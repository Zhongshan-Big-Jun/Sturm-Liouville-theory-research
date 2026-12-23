# Lean lemma index (auto-generated)

> **原声明与文件名.** 加权弦的光滑参考和合并阶梯入口列在声明表中. 对照 Legendre 递推时还需补齐五个归档外的源文件. [恢复旧工程](../formal/legacy-portable/README.md) · [10 月 12–19 日的声明与范围](../formal/legacy-portable/notes.md) · [现行核验](../formal/README.md)

<!-- lean-joint-current:start -->
## 2026-10-09 Current model declarations

| Declaration | Actual source and scope |
| --- | --- |
| `SLVerified.krein_domain_root` | [Formal root](SLVerified.lean), 8-component complex L2 integral-domain increment |
| `SL.Krein.boundary_invariant`, `operator_eq_action` | [IntegralDomain](SL/Krein/IntegralDomain.lean), genuine class-independent traces/action |
| `SL.Krein.operator_linear` | [LinearDomain](SL/Krein/LinearDomain.lean), actual complex linear map on domain |
| `SL.Krein.from_l2_second`, `representative_parameterization` | [IntegralConstruction](SL/Krein/IntegralConstruction.lean), all MemLp2 Second and complex initial values |
| `SL.Krein.IntegralRepresentative.weak_derivative_pair` | [WeakDerivative](SL/Krein/WeakDerivative.lean), coordinate AC and actual weak integration identities |
| `SLVerified.krein_polynomial_root` | [Formal root](SLVerified.lean), 4-component polynomial-domain/action/energy increment |
| `SL.Krein.polynomial_mem_domain`, `operator_on_polynomial` | [PolynomialBridge](SL/Krein/PolynomialBridge.lean), all real boundary polynomials |
| `SL.Krein.operator_polynomial_energy` | [PolynomialEnergy](SL/Krein/PolynomialEnergy.lean), real-polynomial complexifications and all real c |
| `SLVerified.weighted_dd_root` | [Formal root](SLVerified.lean), general-density norm bridge plus all constant DD modes |
| `SL.Weighted.weighted_norm_eq_mass` | [L2Bridge](SL/Weighted/L2Bridge.lean), arbitrary positive bounded measurable density |
| `SL.Weighted.ConstantDD.constant_dd_l2_root` | [ConstantDD](SL/Weighted/ConstantDD.lean), all positive length/density/index, actual solution and unit L2 vector |

These are actual declarations, not standalone exact-leaf receipts. Three composed roots have current v3 strict machine evidence, final v4 status recheck and separately accepted fresh semantic reviews. This does not create standalone exact-leaf receipts or close the open mathematical connections. Open connections and the nonempty independent contracts are in [targets.json](targets.json) and [STATUS](STATUS.md).
<!-- lean-joint-current:end -->

## 2026-09-26 AuditRound12 additions

32 authored declarations; complete 59-entry export includes generated helpers. All n including zero, real matrices, actual coordinate Equiv, normalized compression and odd rank-one algebra. [Scope and independent execution](../reports/proof-audit-round12-20260926/REPORT.md).

| Declaration | Source |
| --- | --- |
| `AuditRound12.Be` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.Bo` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.E` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.Kp` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.KpEven` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.KpOdd` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.P` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.Pair` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.S` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.audit_root` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.basis_relations` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.convention_bridge` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.coordinate_bridge` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.distinct_sectors_counterexample` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.involutions` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.normalization` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.normalizedBe` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.normalizedBo` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.oddVector` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.odd_rank_one` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.order` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.orderedBe` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.orderedBo` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.orderedP` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.orderedS` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.ordered_compressions` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.outer` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.paired` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.rawKe` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.rawKo` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.sector_exchange` | [AuditRound12.lean](SL/AuditRound12.lean) |
| `AuditRound12.sign` | [AuditRound12.lean](SL/AuditRound12.lean) |


## 2026-09-26 AuditRound11 additions

The 26 authored declarations below have a separate 37-entry full export, including generated helpers. Fresh blind readback and another reviewer's actual compilation/contract comparison passed. All matrix scalars are real; n may be 0; JP=-PJ remains a premise, and explicit boundary matrices do not formalize their analytic trace identification. [Exact scope and evidence](../reports/proof-audit-round11-20260926/REPORT.md).

| Declaration | Source |
| --- | --- |
| `AuditRound11.PairIndex` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.Square` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.PairedMatrix` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.reversal` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.parity_basis` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.parity_inverse` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.parity_sign` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.parity_matrix` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.physical_reflection` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.boundary_even` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.boundary_odd` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.parity_basis_identities` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.parity_relation` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.anticommuting_blocks` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.commuting_blocks` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.parity_determinant` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.off_diagonal_determinant` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.anticommuting_determinant` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.reflection_increment` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.reflection_parity` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.boundary_determinants` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.boundary_positive` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.paired_coordinate_actions` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.boundary_full` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.boundary_correction` | [AuditRound11.lean](SL/AuditRound11.lean) |
| `AuditRound11.root` | [AuditRound11.lean](SL/AuditRound11.lean) |

## 2026-09-25 AuditRound10 additions

These28 named declarations were independently compiled and reviewed; the full export also includes10 compiler-generated declarations. Phase results retain explicit monotonicity, continuity where needed, and per-index brackets. See [scope and evidence](../reports/proof-audit-round10-20260925/REPORT.md). Historical rows below retain their original evidence scope.

| File | Declaration | Current scope |
| --- | --- | --- |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.Vec` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.J` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.P_preserve` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.P_break` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.reflect` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.linear_interfaces` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.reversal_coordinate` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.reversal_involution` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.projection_coordinates` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.preserve_eigen` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.break_eigen` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.projection_decomposition` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.projection_idempotence` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.projection_annihilation` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.projection_fixed_iff` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.reversal_dot` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.projection_orthogonal` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.reflection_involution` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.reflection_perturbation` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.reflection_at_fixed` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.preserved_perturbation_iff` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.phase_root` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.phase_root_unique` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.bracket_unique_root` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.phase_index_order` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.indexed_roots_strict_mono` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.enumeration_from_brackets` | LOCAL_CHECKED; see contract |
| [AuditRound10.lean](SL/AuditRound10.lean) | `AuditRound10.root` | LOCAL_CHECKED; see contract |

## Historical index

Reuse before re-proving: search this table for an existing declaration.

| File | Declaration | Status |
| --- | --- | --- |
| `BalancedPhase.lean` | `theta_cos` | `VERIFIED` |
| `BalancedPhase.lean` | `phi_cos` | `VERIFIED` |
| `BalancedPhase.lean` | `theta_pos` | `VERIFIED` |
| `BalancedPhase.lean` | `theta_lt_pi_div_two` | `VERIFIED` |
| `BalancedPhase.lean` | `phi_pos` | `VERIFIED` |
| `BalancedPhase.lean` | `phi_lt_pi_div_two` | `VERIFIED` |
| `BalancedPhase.lean` | `sup_secular_bracket` | `VERIFIED` |
| `BalancedPhase.lean` | `sup_secular` | `VERIFIED` |
| `BalancedPhase.lean` | `arccos_neg_theta` | `VERIFIED` |
| `BalancedPhase.lean` | `nu_closed_form` | `VERIFIED` |
| `BalancedPhase.lean` | `eq_theta_of_cos` | `VERIFIED` |
| `BalancedPhase.lean` | `eq_pi_sub_theta_of_cos` | `VERIFIED` |
| `BalancedPhase.lean` | `roots_of_secular` | `VERIFIED` |
| `BalancedPhase.lean` | `phi_tan_sq` | `VERIFIED` |
| `BalancedPhase.lean` | `arccos_neg_phi` | `VERIFIED` |
| `BalancedPhase.lean` | `mu_closed_form` | `VERIFIED` |
| `BalancedPhase.lean` | `lambda1_phase` | `VERIFIED` |
| `BalancedPhase.lean` | `lambda2_phase` | `VERIFIED` |
| `BalancedPhase.lean` | `ratio_of_lambdas` | `VERIFIED` |
| `Completeness.lean` | `qR_nonneg` | `VERIFIED` |
| `Completeness.lean` | `qR_ge_one` | `VERIFIED` |
| `Completeness.lean` | `BR_nonneg` | `VERIFIED` |
| `Completeness.lean` | `B'R_nonneg` | `VERIFIED` |
| `Completeness.lean` | `AR_sub_BR` | `VERIFIED` |
| `Completeness.lean` | `A'R_sub_B'R` | `VERIFIED` |
| `Completeness.lean` | `AR_sub_BR_ge_c` | `VERIFIED` |
| `Completeness.lean` | `A'R_sub_B'R_ge_c` | `VERIFIED` |
| `Completeness.lean` | `KcR_sub` | `VERIFIED` |
| `Completeness.lean` | `KcR_monomial` | `VERIFIED` |
| `Completeness.lean` | `KcR_X_pow` | `VERIFIED` |
| `Completeness.lean` | `AR_prod` | `VERIFIED` |
| `Completeness.lean` | `A'R_prod` | `VERIFIED` |
| `Completeness.lean` | `BR_coeff` | `VERIFIED` |
| `Completeness.lean` | `B'R_coeff` | `VERIFIED` |
| `Completeness.lean` | `BR_prod` | `VERIFIED` |
| `Completeness.lean` | `B'R_prod` | `VERIFIED` |
| `Completeness.lean` | `KcR_pEven` | `VERIFIED` |
| `Completeness.lean` | `KcR_pOdd` | `VERIFIED` |
| `Completeness.lean` | `apply_C_mul_X_pow` | `VERIFIED` |
| `Completeness.lean` | `even_recurrence` | `VERIFIED` |
| `Completeness.lean` | `odd_recurrence` | `VERIFIED` |
| `Completeness.lean` | `constant_orth_moment_zero` | `VERIFIED` |
| `Completeness.lean` | `linear_orth_moment_zero` | `VERIFIED` |
| `Completeness.lean` | `scaling` | `VERIFIED` |
| `Completeness.lean` | `even_scaling` | `VERIFIED` |
| `Completeness.lean` | `odd_scaling` | `VERIFIED` |
| `Completeness.lean` | `even_moment_scaling` | `VERIFIED` |
| `Completeness.lean` | `odd_moment_scaling` | `VERIFIED` |
| `Completeness.lean` | `u_ge_one_even` | `VERIFIED` |
| `Completeness.lean` | `u_ge_one_odd` | `VERIFIED` |
| `Completeness.lean` | `bound_tendsto_annihilate` | `VERIFIED` |
| `Completeness.lean` | `sqrt_bound_small` | `VERIFIED` |
| `Completeness.lean` | `sqrt_bound_small'` | `VERIFIED` |
| `Completeness.lean` | `even_annihilation` | `VERIFIED` |
| `Completeness.lean` | `odd_annihilation` | `VERIFIED` |
| `Completeness.lean` | `all_moments_zero` | `VERIFIED` |
| `Completeness.lean` | `exists_polynomial_sup_approx` | `VERIFIED` |
| `Completeness.lean` | `momentFunctional_eq_zero_of_moments_zero` | `VERIFIED` |
| `Completeness.lean` | `integral_sq_eq_zero_of_all_moments_zero` | `VERIFIED` |
| `Completeness.lean` | `completeness_contradiction` | `VERIFIED` |
| `Completeness.lean` | `completeness_ae_zero` | `VERIFIED` |
| `DensBC_O1_Scaffold.lean` | `theorem2_obstruction_system` | `SCAFFOLD` |
| `DensBC_O1_Scaffold.lean` | `theorem3_run_lemma` | `SCAFFOLD` |
| `DensBC_O1_Scaffold.lean` | `theorem4_diagonal_reduction` | `SCAFFOLD` |
| `DensBC_O1_Scaffold.lean` | `theorem5_finite_rank_structure` | `SCAFFOLD` |
| `DensBC_O1_Scaffold.lean` | `O1'_open` | `SCAFFOLD` |
| `DensBCEmpty.lean` | `closure_span_empty_eq_bot` | `VERIFIED` |
| `DensBCEmpty.lean` | `closure_span_empty` | `VERIFIED` |
| `DensBCEmpty.lean` | `eq_bot_of_dense_of_empty` | `VERIFIED` |
| `DensBCO1p2Hlambda.lean` | `DensBCO1p2Hlambda_main` | `SCAFFOLD` |
| `DensBCO1p2Hlambda.lean` | `DensBCO1p2Hlambda_obligation_1` | `SCAFFOLD` |
| `DensBCO1pDecision.lean` | `DensBCO1pDecision_main` | `SCAFFOLD` |
| `DensBCO1pDecision.lean` | `DensBCO1pDecision_obligation_1` | `SCAFFOLD` |
| `DensenessCriteria.lean` | `in` | `VERIFIED` |
| `DensenessCriteria.lean` | `sparse_even_apply` | `VERIFIED` |
| `DensenessCriteria.lean` | `sparse_odd_apply` | `VERIFIED` |
| `DensenessCriteria.lean` | `even_moments_of_orthogonal` | `VERIFIED` |
| `DensenessCriteria.lean` | `odd_moments_of_orthogonal` | `VERIFIED` |
| `DensenessCriteria.lean` | `even_orthogonal_of_moments` | `VERIFIED` |
| `DensenessCriteria.lean` | `odd_orthogonal_of_moments` | `VERIFIED` |
| `DensenessCriteria.lean` | `sparse_moment_characterization` | `VERIFIED` |
| `H1Isometry.lean` | `ftc_delta` | `VERIFIED` |
| `H1Isometry.lean` | `h1Inner_eq_h1MomentFunctional` | `VERIFIED` |
| `H1Isometry.lean` | `h1Inner_moments_zero_of_orthogonal` | `VERIFIED` |
| `H1Isometry.lean` | `eq_zero_of_moments_zero` | `VERIFIED` |
| `H1Isometry.lean` | `h1Inner_eq_zero_of_orthogonal` | `VERIFIED` |
| `H1Isometry.lean` | `moments_zero_sq_le` | `VERIFIED` |
| `H1Isometry.lean` | `delta_sq_le_two_int_sq` | `VERIFIED` |
| `H1Isometry.lean` | `h1NormSq_nonneg` | `VERIFIED` |
| `H1Isometry.lean` | `h1NormSq_eq_zero_imp_sq_int_zero` | `VERIFIED` |
| `H1Isometry.lean` | `h1NormSq_eq_zero_imp_ae_zero` | `VERIFIED` |
| `H3Completeness.lean` | `constant_orth_moment_zero` | `VERIFIED` |
| `H3Completeness.lean` | `linear_orth_moment_zero` | `VERIFIED` |
| `H3Completeness.lean` | `even_recurrence` | `VERIFIED` |
| `H3Completeness.lean` | `odd_recurrence` | `VERIFIED` |
| `H3Completeness.lean` | `even_moment_scaling` | `VERIFIED` |
| `H3Completeness.lean` | `odd_moment_scaling` | `VERIFIED` |
| `H3Completeness.lean` | `two_pow_ge` | `VERIFIED` |
| `H3Completeness.lean` | `factorial_two_mul_ge_pow` | `VERIFIED` |
| `H3Completeness.lean` | `superfactorial_unbounded` | `VERIFIED` |
| `H3Completeness.lean` | `prod_Icc_two_cast_factorial` | `VERIFIED` |
| `H3Completeness.lean` | `even_growth` | `VERIFIED` |
| `H3Completeness.lean` | `odd_growth` | `VERIFIED` |
| `H3Completeness.lean` | `superfactorial_annihilate` | `VERIFIED` |
| `H3Completeness.lean` | `even_annihilation` | `VERIFIED` |
| `H3Completeness.lean` | `odd_annihilation` | `VERIFIED` |
| `H3Completeness.lean` | `all_moments_zero_of_orthogonal` | `VERIFIED` |
| `H3Completeness.lean` | `h1_moments_zero_of_orthogonal` | `VERIFIED` |
| `H3MomentBound.lean` | `delta_X_pow_even` | `VERIFIED` |
| `H3MomentBound.lean` | `delta_X_pow_odd` | `VERIFIED` |
| `H3MomentBound.lean` | `derivative_moment` | `VERIFIED` |
| `H3MomentBound.lean` | `apply_X_pow_even` | `VERIFIED` |
| `H3MomentBound.lean` | `apply_X_pow_odd` | `VERIFIED` |
| `H3MomentBound.lean` | `sqrt_ineq_even` | `VERIFIED` |
| `H3MomentBound.lean` | `sqrt_ineq_odd` | `VERIFIED` |
| `H3MomentBound.lean` | `sqrt_two_div_four_m_plus_one_le` | `VERIFIED` |
| `H3MomentBound.lean` | `sqrt_two_div_four_m_plus_three_le` | `VERIFIED` |
| `H3MomentBound.lean` | `sqrt_two_le` | `VERIFIED` |
| `H3MomentBound.lean` | `even_moment_bound` | `VERIFIED` |
| `H3MomentBound.lean` | `odd_moment_bound` | `VERIFIED` |
| `H3MomentBound.lean` | `even_moment_bound_sqrt` | `VERIFIED` |
| `H3MomentBound.lean` | `odd_moment_bound_sqrt` | `VERIFIED` |
| `HsOperatorDomain_Scaffold.lean` | `InKreinDomain` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `kreinDeficit` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `mo_even_membership` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `mo_odd_membership` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `legendre_deficit_pos` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `deficit_strict_increasing` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `aSeq_pos` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `kreinSobolev_deficit_pos` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `spd_spaces_differ` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `nd_not_dense` | `SCAFFOLD` |
| `HsOperatorDomain_Scaffold.lean` | `Q1a_general_degree_spectrum_open` | `SCAFFOLD` |
| `HsOrthogonalSystems.lean` | `aSeq_zero` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `aSeq_one` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `aSeq_two` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `aSeq_three` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `aSeq_four` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `legendreCoeff_ne_zero` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `mem_range_div_two` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `natDegree_legendreClosed` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `KcR_iter_inv_iter` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `KcR_zero` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `KcR_iter_zero` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `KcR_inv_zero` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `KcR_inv_iter_zero` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `natDegree_KcR` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `natDegree_KcR_inv` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `natDegree_iter_KcR_inv` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_even_pairing` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_odd_pairing` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_even_deg` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_odd_deg` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `LegendreFacts` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `KreinSobolevFacts` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_even_main` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_odd_main` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `qnEven_r0` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `qnOdd_r0` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_pairing_even_r0` | `VERIFIED` |
| `HsOrthogonalSystems.lean` | `hs_pairing_odd_r0` | `VERIFIED` |
| `KcPolynomial.lean` | `derivative_two_X_pow` | `VERIFIED` |
| `KcPolynomial.lean` | `Kc_sub` | `VERIFIED` |
| `KcPolynomial.lean` | `Kc_monomial` | `VERIFIED` |
| `KcPolynomial.lean` | `Kc_X_pow` | `VERIFIED` |
| `KcPolynomial.lean` | `A_prod` | `VERIFIED` |
| `KcPolynomial.lean` | `A'_prod` | `VERIFIED` |
| `KcPolynomial.lean` | `B_coeff` | `VERIFIED` |
| `KcPolynomial.lean` | `B'_coeff` | `VERIFIED` |
| `KcPolynomial.lean` | `B_prod` | `VERIFIED` |
| `KcPolynomial.lean` | `B'_prod` | `VERIFIED` |
| `KcPolynomial.lean` | `Kc_pEven` | `VERIFIED` |
| `KcPolynomial.lean` | `Kc_pOdd` | `VERIFIED` |
| `KcPolynomial.lean` | `A_sub_B` | `VERIFIED` |
| `KcPolynomial.lean` | `A'_sub_B'` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `delta` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `poly_ftc` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `pair0_one` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `pair0_X` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `integral_sq_sub_const` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `integral_g_sq_eq_pair0` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `pair0_affine` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `pair0_self_eq_zero_imp_affine` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `radical_pair0` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `legendreClosed_zero` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `legendreClosed_one` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_zero` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_one` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_two` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_three` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `aSeq_five` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `aSeq_six` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_norm_zero` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_norm_one` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_norm_two` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_norm_three` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `kS_norm_four` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `tendsto_inv_nhdsWithin_0_pos_atTop` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `tendsto_one_div_sq_nhdsWithin_0_pos_atTop` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `tendsto_add_atTop` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `tendsto_norm_four_atTop` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `sN_natDegree` | `VERIFIED` |
| `KreinDegenerateLimit.lean` | `poly_mem_span_quotient` | `VERIFIED` |
| `KreinHighGrowth.lean` | `one_le_sq` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_rec` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_nonneg_step_ge` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_nonneg` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_step_ge` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_lower_step` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_upper_step` | `VERIFIED` |
| `KreinHighGrowth.lean` | `lowerEvenProd` | `VERIFIED` |
| `KreinHighGrowth.lean` | `lowerOddProd` | `VERIFIED` |
| `KreinHighGrowth.lean` | `upperEvenProd` | `VERIFIED` |
| `KreinHighGrowth.lean` | `upperOddProd` | `VERIFIED` |
| `KreinHighGrowth.lean` | `lowerEvenProd_pos` | `VERIFIED` |
| `KreinHighGrowth.lean` | `lowerOddProd_pos` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_lower_even` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_lower_odd` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_upper_even` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_upper_odd` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_growth_even` | `VERIFIED` |
| `KreinHighGrowth.lean` | `aSeq_growth_odd` | `VERIFIED` |
| `KreinHighGrowth.lean` | `tendsto_const_div_pow_nhdsWithin_0_pos_atTop` | `VERIFIED` |
| `KreinHighGrowth.lean` | `norm_even_ge` | `VERIFIED` |
| `KreinHighGrowth.lean` | `norm_odd_ge` | `VERIFIED` |
| `KreinHighGrowth.lean` | `tendsto_norm_even_atTop` | `VERIFIED` |
| `KreinHighGrowth.lean` | `tendsto_norm_odd_atTop` | `VERIFIED` |
| `KreinHighGrowth.lean` | `tendsto_norm_atTop` | `VERIFIED` |
| `LeftDefDensity_Scaffold.lean` | `l1prime_whole_space_dense` | `SCAFFOLD` |
| `LeftDefDensity_Scaffold.lean` | `l1doubleprime_sparse_not_dense` | `SCAFFOLD` |
| `LeftDefDensity_Scaffold.lean` | `l2_projection_density` | `SCAFFOLD` |
| `LeftDefDensity_Scaffold.lean` | `l3_transfer_descent` | `SCAFFOLD` |
| `LeftDefDensity_Scaffold.lean` | `l4_all_kept_implies_whole` | `SCAFFOLD` |
| `LeftDefDensity_Scaffold.lean` | `l5_counterexample` | `SCAFFOLD` |
| `LeftDefDensity_Scaffold.lean` | `O1'LD_open` | `SCAFFOLD` |
| `MinDirectionAudit_Scaffold.lean` | `min_direction_accepted_claims` | `SCAFFOLD` |
| `MomentBound.lean` | `integral_x_pow_even` | `VERIFIED` |
| `MomentBound.lean` | `norm_sq_x_pow` | `VERIFIED` |
| `MomentBound.lean` | `cs_moment` | `VERIFIED` |
| `MomentBound.lean` | `moment_bound` | `VERIFIED` |
| `MomentGrowth.lean` | `denom_pos` | `VERIFIED` |
| `MomentGrowth.lean` | `A_sub_B` | `VERIFIED` |
| `MomentGrowth.lean` | `B_nonneg` | `VERIFIED` |
| `MomentGrowth.lean` | `A_sub_B_ge_four` | `VERIFIED` |
| `MomentGrowth.lean` | `A_sub_B_ge_c` | `VERIFIED` |
| `MomentGrowth.lean` | `u_recurrence` | `VERIFIED` |
| `MomentGrowth.lean` | `u_recurrence'` | `VERIFIED` |
| `MomentGrowth.lean` | `u_two` | `VERIFIED` |
| `MomentGrowth.lean` | `step_monotone` | `VERIFIED` |
| `MomentGrowth.lean` | `monotone_pos` | `VERIFIED` |
| `MomentGrowth.lean` | `key_growth` | `VERIFIED` |
| `MomentGrowth.lean` | `growth` | `VERIFIED` |
| `MomentRecurrence.lean` | `even_recurrence` | `VERIFIED` |
| `MomentRecurrence.lean` | `odd_recurrence` | `VERIFIED` |
| `MomentRecurrence.lean` | `constant_orth_moment_zero` | `VERIFIED` |
| `MomentRecurrence.lean` | `linear_orth_moment_zero` | `VERIFIED` |
| `MomentRecurrence.lean` | `scaling` | `VERIFIED` |
| `MomentRecurrence.lean` | `even_scaling` | `VERIFIED` |
| `MomentRecurrence.lean` | `odd_scaling` | `VERIFIED` |
| `MomentRecurrence.lean` | `even_moment_scaling` | `VERIFIED` |
| `MomentRecurrence.lean` | `odd_moment_scaling` | `VERIFIED` |
| `ProjectionDensity.lean` | `dense_image_of_surjective_continuous` | `VERIFIED` |
| `ProjectionDensity.lean` | `surjective_orthogonalProjectionOnto` | `VERIFIED` |
| `ProjectionDensity.lean` | `projection_dense_image` | `VERIFIED` |
| `ProjectionDensity.lean` | `projection_polynomial_dense` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `J` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `Tcell` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `Tend` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `M` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `F` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `J_mul_J` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `J_Tcell` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `J_Tend` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `J_conj_pow` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `Tend_pi_sub_of` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `Tcell_pow_pi_sub` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `M_reflection` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `J_conj_entry` | `VERIFIED` |
| `ReflectionSymmetry.lean` | `F_reflection` | `VERIFIED` |
| `Stability.lean` | `log_one_add_ge_self_div_one_add` | `VERIFIED` |
| `Stability.lean` | `log_one_add_min_half` | `VERIFIED` |
| `Stability.lean` | `sum_min_half_le_log_prod` | `VERIFIED` |
| `Stability.lean` | `sum_log_le_log_prod` | `VERIFIED` |
| `Stability.lean` | `tendsto_log_nat_atTop` | `VERIFIED` |
| `Stability.lean` | `tendsto_half_S_sub_beta_log` | `VERIFIED` |
| `Stability.lean` | `superpolynomial_of_logdiv` | `VERIFIED` |
| `Stability.lean` | `superpolynomial_of_divergent_sum` | `VERIFIED` |
| `Stability.lean` | `superpolynomial_of_logsum` | `VERIFIED` |
| `Stability.lean` | `annihilate_of_superpolynomial` | `VERIFIED` |
| `Stability.lean` | `annihilate_of_divergent_sum` | `VERIFIED` |
| `Stability.lean` | `constant_orth_moment_zero` | `VERIFIED` |
| `Stability.lean` | `linear_orth_moment_zero` | `VERIFIED` |
| `Stability.lean` | `even_recurrence` | `VERIFIED` |
| `Stability.lean` | `odd_recurrence` | `VERIFIED` |
| `Stability.lean` | `stability_moments_zero` | `VERIFIED` |
| `Stability.lean` | `sharp_eps` | `VERIFIED` |
| `Stability.lean` | `sharp_AB` | `VERIFIED` |
| `Stability.lean` | `sharp_B_nonneg` | `VERIFIED` |
| `Stability.lean` | `sharp_product_eq` | `VERIFIED` |
| `Stability.lean` | `sum_inv_Icc_two_le_log` | `VERIFIED` |
| `Stability.lean` | `sharp_poly_bound` | `VERIFIED` |
| `Stability.lean` | `sharp_recurrence` | `VERIFIED` |
| `Stability.lean` | `sharp_term_bound` | `VERIFIED` |
| `Stability.lean` | `sharp_series_summable` | `VERIFIED` |
| `StabilityGrowth.lean` | `u_recurrence` | `VERIFIED` |
| `StabilityGrowth.lean` | `u_recurrence'` | `VERIFIED` |
| `StabilityGrowth.lean` | `u_one` | `VERIFIED` |
| `StabilityGrowth.lean` | `u_zero` | `VERIFIED` |
| `StabilityGrowth.lean` | `u_two` | `VERIFIED` |
| `StabilityGrowth.lean` | `step_monotone` | `VERIFIED` |
| `StabilityGrowth.lean` | `monotone_pos` | `VERIFIED` |
| `StabilityGrowth.lean` | `u_nonneg` | `VERIFIED` |
| `StabilityGrowth.lean` | `key_growth` | `VERIFIED` |
| `StabilityGrowth.lean` | `product_growth` | `VERIFIED` |
| `StabilityGrowth.lean` | `one_add_eps` | `VERIFIED` |
| `StabilityGrowth.lean` | `eps_nonneg` | `VERIFIED` |
| `StabilityGrowth.lean` | `product_growth_eps` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Gamma0` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `gamma0` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `W0` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Phi` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `G` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0_sq` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0_pos` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0_gt_four_fifths` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0_lt_five_sixths` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0_le_one` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0_div_one_add_q0_gt_four_ninths` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `q0_div_one_add_q0_lt_one` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Gamma0_nonneg` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Gamma0_le_pi` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Gamma0_pos` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `cos_Gamma0` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Gamma0_lt_pi_div_two_sub_four_ninths` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Gamma0_lt_pi_div_two` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `cot_Gamma0_gt_half` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `cot_ge_cot_Gamma0` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `W0_lt_four_thirds_q0` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Phi_nonneg` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Phi_le_one` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Phi_ge_sq` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `six_sqrt_six_sub_six_div_five_gt_four_thirds` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `P1_bound` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `P1_neg` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `P2_bound` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `Fep_lt_zero_of_nonneg` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `P1_lt_P2` | `VERIFIED` |
| `SymlineKeyLemma.lean` | `gamma0_mono` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Phi` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Mf` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `FeEquiv` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Delta` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `T` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `rho` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Phi_nonneg` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Phi_eq` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `P1` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `P1_tan` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `FeEquiv_eq` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `FeEquiv_iff_rho_lt_one` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `p` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Q0` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `rho0` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `one_sub_sq_nonneg` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `p_eq_sq_half` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `p_sub_sq_nonneg` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `T_pos` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `t_div_add_le_one` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `exists_gamma_star` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `gamma_star_gt_pi_div_four` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `gamma_star_lt_nine_pi_div_twenty` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `gamma_star_tan` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `gamma_star_pos` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `gamma_star_lt_pi_div_two` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `strictConcaveOn_f` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `f_pi_div_four_gt` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `ys2_of_ge_gamma_star` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Delta_pos` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `Q0_nonneg` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `P2` | `VERIFIED` |
| `SymlineTensionRatio.lean` | `tension_ratio_chain` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `Mf` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `Fe` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `Mf_pos` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `FeHalf_neg` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `FeZero_limit_pos` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `positive_of_no_zero_and_pos` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `negative_of_no_zero_and_neg` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `existsUnique_zero_signs_of_nonneg_mono` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `Fe_deriv_neg_of_nonneg` | `VERIFIED` |
| `SymlineUniqueZero.lean` | `keylemma_concrete` | `VERIFIED` |
| `ThirdOrder.lean` | `IsSolution` | `VERIFIED` |
| `ThirdOrder.lean` | `ratioMap` | `VERIFIED` |
| `ThirdOrder.lean` | `fixed_point_iff` | `VERIFIED` |
| `ThirdOrder.lean` | `reduction` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `eSeq_eq` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `eSeq_ne_zero_iff` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `TEven_of_trajectory_at` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `TOdd_of_trajectory_at` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `TEven_eq_factor` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `TOdd_eq_factor` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `beta_two_of_TEven` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `beta_two_of_TOdd` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `even_beta_classification` | `VERIFIED` |
| `ThirdOrderClassification.lean` | `odd_beta_classification` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `prodFactors` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `cast_factorial_shift` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `factorial_shift_7` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `factorial_shift_9` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `eSeq_ne_zero` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `even_plus` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `even_minus` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `odd_plus` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `odd_minus` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `ratio_even` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `ratio_odd` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `fixed_point_even_mul` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `fixed_point_odd_mul` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `fixed_point_even` | `VERIFIED` |
| `ThirdOrderClosedForms.lean` | `fixed_point_odd` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `IsSolution2` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `Acoef` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `Bcoef` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `W` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sumW` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sInd` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `casoratian` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `withInitial` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `W_zero` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `W_one` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `W_two` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sumW_succ` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sumW_zero` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sumW_two` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `W_mul` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sumW_one` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sumW_three` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `variation_constant_solution` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `casoratian_sInd` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `casoratian_prop` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `lin_indep_sInd` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `withInitial_succ` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `withInitial_eq_source` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sInd_zero` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `sInd_one` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `reduction_named` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `reduction_converse` | `VERIFIED` |
| `ThirdOrderMinimal.lean` | `zInd_solution` | `VERIFIED` |
| `TransferMatrix.lean` | `supM1` | `VERIFIED` |
| `TransferMatrix.lean` | `supM2` | `VERIFIED` |
| `TransferMatrix.lean` | `supM3` | `VERIFIED` |
| `TransferMatrix.lean` | `supM3_top_right` | `VERIFIED` |
| `TransferMatrix.lean` | `supM3_top_right_eq_zero_iff` | `VERIFIED` |
| `TransferMatrix.lean` | `sup_bracket_pi_sub` | `VERIFIED` |
| `TransferMatrix.lean` | `supM3_top_right_theta` | `VERIFIED` |
| `TransferMatrix.lean` | `supM3_top_right_pi_sub_theta` | `VERIFIED` |
| `TransferMatrix.lean` | `infM1` | `VERIFIED` |
| `TransferMatrix.lean` | `infM2` | `VERIFIED` |
| `TransferMatrix.lean` | `infM3` | `VERIFIED` |
| `TransferMatrix.lean` | `infM3_top_right` | `VERIFIED` |
| `TransferMatrix.lean` | `infM3_top_right_eq_zero_iff` | `VERIFIED` |
| `TransferMatrix.lean` | `inf_bracket_phi` | `VERIFIED` |
| `TransferMatrix.lean` | `infM3_top_right_phi` | `VERIFIED` |
| `TransferMatrix.lean` | `le_of_strictMono_double` | `VERIFIED` |
| `TransferMatrix.lean` | `ratio_le_of_strictMono_double` | `VERIFIED` |
| `TransferOperator.lean` | `factorial_cast_ne_zero` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_add` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_sum` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_polynomial_sum` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_C_mul` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_C_mul_X_pow` | `VERIFIED` |
| `TransferOperator.lean` | `half_gap_product_zero` | `VERIFIED` |
| `TransferOperator.lean` | `transferCoeff_zero` | `VERIFIED` |
| `TransferOperator.lean` | `transferCoeff_zero_rec` | `VERIFIED` |
| `TransferOperator.lean` | `transferCoeff_rec` | `VERIFIED` |
| `TransferOperator.lean` | `transferPoly_zero` | `VERIFIED` |
| `TransferOperator.lean` | `transferPoly_eq_split` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_transferPoly_step` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_transferPoly` | `VERIFIED` |
| `TransferOperator.lean` | `coeff_transferPoly` | `VERIFIED` |
| `TransferOperator.lean` | `natDegree_transferPoly` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_inj` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_inv_left` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_inv_right` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_inv_iter_X_pow` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_inv_left_public` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_inv_right_public` | `VERIFIED` |
| `TransferOperator.lean` | `KcR_inj_public` | `VERIFIED` |
| `KpOddFirstZero_Scaffold.lean` | `positive_offdiag_excludes_double_zero` | `SCAFFOLD` |
| `KpOddFirstZero_Scaffold.lean` | `scalar_first_zero_of_det` | `SCAFFOLD` |
| `KpOddFirstZero_Scaffold.lean` | `no_branch_same_sign_kernel` | `OPEN_SCAFFOLD` |
