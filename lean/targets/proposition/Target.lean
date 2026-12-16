import Mathlib

open Polynomial

/-- Erdős, Herzog and Piranian, Problem 5. The length of the parametrized path
is its total variation on the unit interval. -/
def wishpool_target_prop : Prop :=
  ∀ (f : ℂ[X]), 2 ≤ f.natDegree → f.Monic →
    f.rootSet ℂ ⊆ Metric.ball 0 1 →
    ∃ (z₁ z₂ : ℂ), ({z₁, z₂} : Multiset ℂ) ≤ f.roots ∧
      ∃ γ : ℝ → ℂ,
        ContinuousOn γ (Set.Icc 0 1) ∧
        γ 0 = z₁ ∧ γ 1 = z₂ ∧
        (∀ t ∈ Set.Icc (0 : ℝ) 1, ‖f.eval (γ t)‖ < 1) ∧
        eVariationOn γ (Set.Icc 0 1) < 2
