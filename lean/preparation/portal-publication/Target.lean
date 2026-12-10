import Mathlib

/- Counting definitions follow TrureTuring, RestrictedGrowthLabelOccurrences.lean,
   revision 1161e97e2525bf5f234321685d4420c8c52f30a4, lines 16–27. -/

/-- Largest label in a word stored in reverse chronological order. -/
def MatharA270236F1.maxLabel (w : List ℕ) : ℕ := w.foldr max 0

/-- Restricted-growth words of length n, stored with the most recent label first. -/
def MatharA270236F1.words : ℕ → Finset (List ℕ)
  | 0 => {[]}
  | n + 1 => (MatharA270236F1.words n).biUnion fun w =>
      (Finset.Icc 1 (MatharA270236F1.maxLabel w + 1)).image fun x => x :: w

/-- Total number of occurrences of p across these words. -/
def MatharA270236F1.T (n p : ℕ) : ℕ := (MatharA270236F1.words n).sum fun w => w.count p

/-- OEIS A270236, first conjecture in the FORMULA field. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 < n → MatharA270236F1.T n (n - 1) = 2 + n * (n - 1) / 2
