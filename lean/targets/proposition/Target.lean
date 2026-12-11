import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ), 1 ≤ k →
    ∀ (s : ℕ → ℝ),
      (∀ n : ℕ, 1 ≤ n →
        0 < s n ∧
          s (n + 1) = (n : ℝ) ^ 2 / (s n - (k : ℝ) * (n : ℝ) + 1)) →
      let α : ℝ := ((k : ℝ) + Real.sqrt ((k : ℝ) ^ 2 + 4)) / 2
      ∀ n : ℕ, 1 ≤ n →
        ⌊s n⌋ = ⌊α * (n : ℝ) - (1 + α) / (2 * α - (k : ℝ))⌋
