-- trureturing-ref: dd1a29b7377d3058d0736069dd1a604b28d1a6a5
import Target
import D5.S1.Recurrence.Asymptotic.BosmaConjecture20

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro k hk s hforward
  let α : ℝ := ((k : ℝ) + Real.sqrt ((k : ℝ) ^ 2 + 4)) / 2
  change ∀ n : ℕ, 1 ≤ n →
    ⌊s n⌋ = ⌊α * (n : ℝ) - (1 + α) / (2 * α - (k : ℝ))⌋
  have htail : D5.S1.Recurrence.ContinuedFractionTailBeattyRefutation.IsTail k (-1) s := by
    intro j hj
    obtain ⟨hpos, hstep⟩ := hforward j hj
    have hnext : 0 < s (j + 1) := (hforward (j + 1) (by omega)).1
    have hden : s j - (k : ℝ) * (j : ℝ) + 1 ≠ 0 := by
      intro hz
      rw [hz, div_zero] at hstep
      exact hnext.ne' hstep
    have hcross := (eq_div_iff hden).1 hstep
    have hsub : s j - (k : ℝ) * (j : ℝ) + 1 = (j : ℝ) ^ 2 / s (j + 1) :=
      (eq_div_iff hnext.ne').2 ((mul_comm _ _).trans hcross)
    refine ⟨hpos, ?_⟩
    change s j = (j : ℝ) * (k : ℝ) + (-1 : ℝ) + (j : ℝ) ^ 2 / s (j + 1)
    rw [← hsub]
    ring
  intro n hn
  have hfloor :=
    ((D5.S1.Recurrence.Asymptotic.BosmaConjecture20.conjecture20 k hk).2 s htail n hn).1
  change ⌊s n⌋ = ⌊α * (n : ℝ) - (α + 1) / (2 * α - (k : ℝ))⌋ at hfloor
  rwa [add_comm (1 : ℝ) α]
