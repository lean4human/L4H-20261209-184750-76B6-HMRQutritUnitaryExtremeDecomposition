-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.QutritChannelUnitaryExtremeDecomposition

open scoped ComplexOrder
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf
open D5.S3.Quantum.QuantumChannels.QutritChannelUnitaryExtremeDecomposition
  (result hmrChannel hmrKraus)

private theorem hmr_cp_iff (ψ : HMRQutritMap) :
    hmrCompletelyPositive ψ ↔ MatrixMap.IsCompletelyPositive ψ := by
  change (MatrixMap.choi_matrix ψ).PosSemidef ↔ MatrixMap.IsCompletelyPositive ψ
  exact (MatrixMap.choi_PSD_iff_CP_map ψ).symm

theorem wishpool_solution : wishpool_target_prop := by
  intro α β hα hβ
  obtain ⟨U, weight, ψ, hU, hweight₀, hweight₁, hcp, hunital, htrace, hrank, hucp, hcpt, hdecomp⟩ :=
    result α β hα hβ
  refine ⟨U, weight, ψ, hU, hweight₀, hweight₁, (hmr_cp_iff ψ).mpr hcp,
    hunital, htrace, hrank, ?_, ?_, ?_⟩
  · simpa only [hmr_cp_iff,
      D5.S3.Quantum.QuantumChannels.QutritChannelUnitaryExtremeDecomposition.IsUnital] using hucp
  · simpa only [hmr_cp_iff, hmrTracePreserving, MatrixMap.IsTracePreserving] using hcpt
  · intro ρ
    simpa only [hmrPaperChannel, hmrPaperKraus, hmrChannel, hmrKraus, MatrixMap.of_kraus,
      LinearMap.smul_apply, LinearMap.sum_apply, LinearMap.coe_mk, AddHom.coe_mk,
      Matrix.star_eq_conjTranspose, Matrix.conjTranspose_conjTranspose] using hdecomp ρ
