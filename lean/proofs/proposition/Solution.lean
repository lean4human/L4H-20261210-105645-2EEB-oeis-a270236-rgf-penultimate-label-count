-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  exact D5.S1.Recurrence.Invariants.RestrictedGrowthLabelOccurrences.mathar_f1 n hn
