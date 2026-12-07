import Mathlib

/-- Classical containment. Choose increasing values for the ranks of the pattern,
    then read the values in pattern order as a subsequence of the permutation. -/
def EggeFishburnTenNine.occurs (pattern word : List ℕ) : Prop :=
  let ranks := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ r, 1 ≤ r → r < ranks → value r < value (r + 1)) ∧
    (∀ r, 1 ≤ r → r ≤ ranks → value r ∈ word) ∧
    (pattern.map value).Sublist word

/-- Fishburn avoidance. With zero-based positions, the first two positions
    are adjacent and the first value is one more than the last value. -/
def EggeFishburnTenNine.isFishburn (word : List ℕ) : Prop :=
  ∀ i j, i + 1 < j → j < word.length →
    ¬ (word.getD i 0 = word.getD j 0 + 1 ∧
      word.getD j 0 + 1 < word.getD (i + 1) 0)

/-- Permutations of `1, …, n` avoiding all the given classical patterns. -/
def EggeFishburnTenNine.classicalAvoiders
    (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧ ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- Fishburn permutations of `1, …, n` avoiding all the given classical patterns. -/
def EggeFishburnTenNine.fishburnAvoiders
    (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧ isFishburn word ∧
    ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- Egge, arXiv:2208.01484v1, Conjecture 10.9. -/
def wishpool_target_prop : Prop :=
  open EggeFishburnTenNine in
  ∀ n : ℕ, 1 ≤ n →
    (fishburnAvoiders n [[2, 1, 4, 3], [3, 1, 2, 4]]).ncard =
      (classicalAvoiders n [[2, 3, 1], [4, 1, 2, 3]]).ncard
