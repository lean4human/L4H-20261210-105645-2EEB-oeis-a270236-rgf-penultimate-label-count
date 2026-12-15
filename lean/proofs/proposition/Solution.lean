-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences

open D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences
  (maxLabel words T mathar_f1)

private theorem words_eq_upstream (n : ℕ) : MatharA270236F1.words n = words n := by
  induction n with
  | zero =>
    simp only [MatharA270236F1.words, words]
  | succ n ih =>
    simp only [MatharA270236F1.words, words, ih, MatharA270236F1.maxLabel, maxLabel]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [MatharA270236F1.T, T, words_eq_upstream] using mathar_f1 n hn
