import Mathlib

open scoped BigOperators ComplexOrder

abbrev HMRQutritMatrix := Matrix (Fin 3) (Fin 3) ℂ
abbrev HMRQutritMap := HMRQutritMatrix →ₗ[ℂ] HMRQutritMatrix

/-- The four matrices in Eq. (4), in the order of the paper. -/
noncomputable def hmrPaperKraus (α β : ℂ) : Fin 4 → HMRQutritMatrix :=
  ![!![α, 0, 0; 0, 0, 1; 0, 0, 0],
    !![0, 0, β; 0, 0, 0; 0, 1, 0],
    !![0, -1, 0; 0, 0, 0; -star β, 0, 0],
    !![0, 0, 0; 1, 0, 0; 0, 0, star α]]

/-- The action of Φ on a matrix, with the adjoint on the left. -/
noncomputable def hmrPaperChannel (α β : ℂ) (ρ : HMRQutritMatrix) : HMRQutritMatrix :=
  (1 / 2 : ℂ) • ∑ i, star (hmrPaperKraus α β i) * ρ * hmrPaperKraus α β i

/-- The unnormalized Choi matrix, indexed by output and input coordinates. -/
noncomputable def hmrChoiMatrix (ψ : HMRQutritMap) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  fun (i, j) (k, l) => ψ (Matrix.single j l 1) i k

/-- Choi's characterization of complete positivity in finite dimension. -/
def hmrCompletelyPositive (ψ : HMRQutritMap) : Prop :=
  (hmrChoiMatrix ψ).PosSemidef

def hmrTracePreserving (ψ : HMRQutritMap) : Prop :=
  ∀ ρ, (ψ ρ).trace = ρ.trace

/-- The equal-modulus conjecture in Haagerup, Musat and Ruskai, §2.3.1. -/
def wishpool_target_prop : Prop :=
  ∀ α β : ℂ, ‖α‖ = 1 / Real.sqrt 2 → ‖β‖ = 1 / Real.sqrt 2 →
    ∃ (U : HMRQutritMatrix) (weight : ℝ) (ψ : HMRQutritMap),
      U ∈ Matrix.unitaryGroup (Fin 3) ℂ ∧ 0 ≤ weight ∧ weight ≤ 1 ∧
      hmrCompletelyPositive ψ ∧ ψ 1 = 1 ∧ hmrTracePreserving ψ ∧
      (hmrChoiMatrix ψ).rank = 3 ∧
      ψ ∈ Set.extremePoints ℝ
        {θ : HMRQutritMap | hmrCompletelyPositive θ ∧ θ 1 = 1} ∧
      ψ ∈ Set.extremePoints ℝ
        {θ : HMRQutritMap | hmrCompletelyPositive θ ∧ hmrTracePreserving θ} ∧
      ∀ ρ, hmrPaperChannel α β ρ = (weight : ℂ) • (star U * ρ * U) +
        ((1 - weight : ℝ) : ℂ) • ψ ρ
