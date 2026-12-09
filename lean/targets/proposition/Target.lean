import Mathlib

open Matrix

/-- The right-nested anticommutator of a sequence of `n + 1` observables. -/
def abbottSequentialNestedAnti {d : ℕ} :
    (n : ℕ) → (Fin (n + 1) → Matrix (Fin d) (Fin d) ℂ) → Matrix (Fin d) (Fin d) ℂ
  | 0, A => A 0
  | n + 1, A =>
    A 0 * abbottSequentialNestedAnti n (fun i => A i.succ) +
      abbottSequentialNestedAnti n (fun i => A i.succ) * A 0

/-- The weak-regime pointer-position product mean without post-selection. -/
noncomputable def abbottSequentialPointerMean {d n : ℕ}
    (A : Fin (n + 1) → Matrix (Fin d) (Fin d) ℂ) (ψ : Fin d → ℂ) : ℝ :=
  (2 ^ n : ℝ)⁻¹ * (star ψ ⬝ᵥ (abbottSequentialNestedAnti n A *ᵥ ψ)).re

/-- The uniform lower bound conjectured in §4 of arXiv:1805.09364v3. -/
def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ) (A : Fin (n + 1) → Matrix (Fin d) (Fin d) ℂ), (∀ i, IsStarProjection (A i)) →
    ∀ ψ : Fin d → ℂ, star ψ ⬝ᵥ ψ = 1 → -1 / 8 ≤ abbottSequentialPointerMean A ψ
