import Lake
open Lake DSL

package LeanProof where
  -- Extract formal/legacy-sources.zip in a separate directory first.
  -- Apply the overlay in formal/legacy-portable/README.md before building.

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.31.0"

-- The historical B3 file remains in the archive. The draft target uses
-- its successor in SL.Drafts. Library names below are historical names,
-- not claims about the verification status of these drafts.
lean_lib SL where
  globs := #[
    .one `SL.A6Root1RationalNoGo_Scaffold,
    .one `SL.AuditRound10,
    .one `SL.AuditRound11,
    .one `SL.AuditRound12,
    .one `SL.AuditRound2,
    .one `SL.AuditRound3,
    .one `SL.AuditRound4,
    .one `SL.AuditRound5,
    .one `SL.AuditRound6,
    .one `SL.AuditRound7,
    .one `SL.AuditRound8,
    .one `SL.AuditRound9,
    .one `SL.B3FixedN_Scaffold,
    .one `SL.BalancedPhase,
    .one `SL.Basic,
    .one `SL.Completeness,
    .one `SL.DensBCEmpty,
    .one `SL.DensBCO1p2Hlambda,
    .one `SL.DensBCO1p3BandShift,
    .one `SL.DensBCO1p3WeightedShift_Scaffold,
    .one `SL.DensBCO1pDecision,
    .one `SL.DensBC_O1_Scaffold,
    .one `SL.DensenessCriteria,
    .one `SL.H1Isometry,
    .one `SL.H3Completeness,
    .one `SL.H3MomentBound,
    .one `SL.HsOperatorDomain_Scaffold,
    .one `SL.HsOrthogonalSystems,
    .one `SL.KcPolynomial,
    .one `SL.KpDetCommonBeta_Scaffold,
    .one `SL.KpOddFirstZero_Scaffold,
    .one `SL.KreinDegenerateLimit,
    .one `SL.KreinHighGrowth,
    .one `SL.LeftDefDensity_Scaffold,
    .one `SL.MinDirectionAudit_Scaffold,
    .one `SL.MomentBound,
    .one `SL.MomentGrowth,
    .one `SL.MomentRecurrence,
    .one `SL.O1pLD_L2_Scaffold,
    .one `SL.ProjectionDensity,
    .one `SL.ReflectionSymmetry,
    .one `SL.Stability,
    .one `SL.StabilityGrowth,
    .one `SL.SymlineKeyLemma,
    .one `SL.SymlineTensionRatio,
    .one `SL.SymlineUniqueZero,
    .one `SL.ThirdOrder,
    .one `SL.ThirdOrderClassification,
    .one `SL.ThirdOrderClosedForms,
    .one `SL.ThirdOrderMinimal,
    .one `SL.ThirdOrderGeneral,
    .one `SL.ThirdOrderTail,
    .one `SL.ThirdOrderConstants,
    .one `SL.ThirdOrderBackward,
    .one `SL.ThirdOrderAsymptotics,
    .one `SL.ThirdOrderHyperbolic,
    .one `SL.ThirdOrderRationalObstacle,
    .one `SL.ThirdOrderRationalClassification,
    .one `SL.ThirdOrderSharpAsymptotics,
    .one `SL.ThirdOrderRationalZ,
    .one `SL.ThirdOrderQuadraticClassification,
    .one `SL.ThirdOrderQuadraticSource,
    .one `SL.ThirdOrderQuadraticOriginal,
    .one `SL.TransferMatrix,
    .one `SL.TransferOperator,
    `SL.Analysis.+,
    `SL.Krein.+,
    `SL.Weighted.+,
    `SL.Certificates.+,
    `SL.INF.+,
    `SL.Drafts.+
  ]

@[default_target]
lean_lib SLVerified where
  roots := #[`SLVerified]

lean_lib SLDrafts where
  roots := #[`SLDrafts]

-- Development targets have separate scopes.
lean_lib SLFullVerified where
  roots := #[`SLFullVerified]

-- A conjunction of the incremental statements.
lean_lib SLFullCheckpoint where
  roots := #[`SLFullCheckpoint]

-- Actual measurable weighted DD/DN models and complete naturally indexed bases.
lean_lib SLWeightedFinalImports where
  roots := #[`SLWeightedFinalImports]

-- Actual weak Sobolev, real power completion and A6 proper analytic imports.
lean_lib SLAnalyticFinalImports where
  roots := #[`SLAnalyticFinalImports]

-- Actual full Krein spectrum, weighted refinements and exact finite-cover/atan imports.
lean_lib SLKreinExplicitImports where
  roots := #[`SLKreinExplicitImports]

lean_lib SLWeightedRefinementsFinalImports where
  roots := #[`SLWeightedRefinementsFinalImports]

lean_lib SLN1CertificateImports where
  roots := #[`SLN1CertificateImports]

-- Actual v4 full measurable physical DD/DN, bounded directions and finite cells.
lean_lib SLWeightedPhysicalImports where
  roots := #[`SLWeightedPhysicalImports]

-- Original full-domain M2/IN and complex four-parameter eventual-ratio classification.
lean_lib SLN1M2FullImports where
  roots := #[`SLN1M2FullImports]

lean_lib SLA6QuadraticImports where
  roots := #[`SLA6QuadraticImports]

-- Thirteen raw R10 scalar contracts; physical word/index obligations remain separate.
lean_lib SLR10FullWordImports where
  roots := #[`SLR10FinalImports, `SLR10FullWordImports]

-- Source C4 full half-open domain and actual selected phase R1/R2.
lean_lib SLN1C4RegionsImports where
  roots := #[`SLN1C4RegionsSourceImports, `SLN1C4RegionsImports]

-- Claim A and the all-class B2 statement.
lean_lib SLAcceptedOriginalIncrement where
  roots := #[`SL.INF.ClaimA, `SL.Weighted.GlobalRatioInf]

-- Four accepted open-interval critical-weight source contracts.
lean_lib SLCriticalIntervalFour where
  roots := #[`SLCriticalIntervalFour]

-- Source contracts for low-order powers, critical remainders and retained indices.
lean_lib SLLeftDefiniteAcceptedSmall where
  roots := #[`SLLeftDefiniteAcceptedSmall, `SLKreinLowOrderFull,
    `SLKreinH1CriticalRemainder, `SLMuntzRetainedHarmonicIndexing,
    `SLKreinCriticalTracePSeries]

-- Low-order Bessel and zero-extension statements.
lean_lib SLAcceptedRepairBesselCritical where
  roots := #[`SLFullAcceptance05, `SLFullAcceptance06, `SLFullAcceptance07,
    `SLKreinActualPowerBessel, `SLCriticalZeroExtension]

lean_lib SLSquareWeylSource where
  roots := #[`SLKreinSquareDomainPhysical, `SL.Weighted.MeasurableWeylComplete]

lean_lib SLAlthammerEightSource where
  roots := #[`SLAlthammerEightSource]

lean_lib SLLegendreClosedIdentityRoot where
  roots := #[`SLLegendreClosedIdentityRoot]

lean_lib SLOriginalPolynomialGram where
  roots := #[`SLOriginalPolynomialGram]

lean_lib SLOriginalKreinPolynomialSourceRoot where
  roots := #[`SLOriginalKreinPolynomialSourceRoot]

lean_lib SLWeylEnergySelectedScope where
  roots := #[`WeylStage09]

lean_lib SLOriginalSmoothReferenceQ where
  roots := #[`WeylStage21]

lean_lib SLOriginalCoalescingG2 where
  roots := #[`G2CoalescingSourceContractV460]

lean_lib SLGrubbSameCoordinate where
  roots := #[`GrubbSameCoordinateVerified]

-- These top-level modules are not under the SL namespace or any existing
-- root. A clean Lake build must be able to resolve their imports by name.
lean_lib SLLegacyImports where
  roots := #[
    `G2CoalescingStepL1,
    `GrubbBesselBinomialL1,
    `GrubbBesselExplicitEnvelope,
    `GrubbFourierScaleCurrent,
    `GrubbGaussianLaplaceL1,
    `GrubbL1FourierConvolutionCurrent,
    `GrubbL1FourierEvaluationCoreCurrent,
    `GrubbL1KernelOperatorCurrent,
    `GrubbL1MultiplierTransferCurrent,
    `GrubbLocalBanachCurrent,
    `GrubbLpConvolutionCurrent,
    `GrubbLpDilationCurrent,
    `GrubbNormalizedGaussianL1,
    `GrubbPhysicalBanachCurrent,
    `GrubbPhysicalConvolutionCurrent,
    `GrubbPhysicalDensityCurrent,
    `GrubbPhysicalKernelOperatorCurrent,
    `GrubbPrimaryLocalCurrent,
    `GrubbPrimaryZeroExtensionCurrent,
    `GrubbSameCoordinateDistribution,
    `GrubbSameCoordinateDomain,
    `GrubbSameCoordinateLocal,
    `GrubbSameCoordinateLocalWhole,
    `GrubbSameCoordinateRatioKernel,
    `GrubbSchwartzCompactApproximation,
    `GrubbSchwartzConvolutionCurrent,
    `GrubbStandardLocalCurrent,
    `GrubbTranslationsCurrent,
    `GrubbWholeSobolevCurrent,
    `SLAlthammerPolynomialImports,
    `SLLegendreClosedIdentityRootImports,
    `SLLegendreClosedSourceImports,
    `SLOriginalKreinPolynomialOrthogonalityImports,
    `SLOriginalKreinPolynomialSourceRootImports,
    `SLOriginalPolynomialGramFineTacticImports,
    `SLOriginalPolynomialGramImports,
    `SmoothStepList
  ]
