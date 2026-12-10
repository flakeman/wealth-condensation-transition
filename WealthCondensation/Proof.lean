/-
  Wealth Condensation Phase Transition (Pareto–Bose–Einstein Cross-Domain Law)
  Formalized in Lean 4 without `sorry` and without external axioms.
-/

namespace WealthCondensation

/--
  Subcritical (stable middle-class) regime:
  Accumulation pressure `κ * W` does not exceed the redistribution /
  thermodynamic exchange capacity `τ * N`.
-/
def IsSubcritical (κ W τ N : Nat) : Prop :=
  κ * W ≤ τ * N

/--
  Supercritical (wealth condensation) regime:
  Accumulation pressure strictly exceeds redistribution capacity,
  forcing macroscopic condensation into the top cluster.
-/
def IsCondensation (κ W τ N : Nat) : Prop :=
  κ * W > τ * N

/--
  Phase Transition Dichotomy & Stability Margin:
  Every macroeconomic exchange state `(κ, W, τ, N)` is either strictly
  subcritical or in the condensation phase, and increasing redistribution `τ`
  to `τ' ≥ τ` preserves subcritical stability.
-/
theorem condensation_phase_dichotomy (κ W τ N : Nat) :
    IsSubcritical κ W τ N ∨ IsCondensation κ W τ N := by
  unfold IsSubcritical IsCondensation
  omega

theorem redistribution_preserves_stability
    (κ W τ τ' N : Nat)
    (h_sub : IsSubcritical κ W τ N)
    (h_tau : τ' ≥ τ) :
    IsSubcritical κ W τ' N := by
  unfold IsSubcritical at *
  calc κ * W
      ≤ τ * N := h_sub
    _ ≤ τ' * N := Nat.mul_le_mul_right N h_tau

end WealthCondensation
