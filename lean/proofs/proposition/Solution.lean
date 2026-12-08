-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenNine

open D5.S3.Combinatorics.Fishburn

private theorem occurs_iff (pattern word : List ℕ) :
    EggeFishburnTenNine.occurs pattern word ↔
      D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word := by
  simp [EggeFishburnTenNine.occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.letters,
    D5.S3.Combinatorics.ArrowWilfDefs.Contains]

private theorem fishburnAvoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburnTenNine.fishburnAvoiders n patterns = FishburnDefs.avoiders n patterns := by
  ext word
  change (_ ∧ EggeFishburnTenNine.isFishburn word ∧ _) ↔
    (_ ∧ FishburnDefs.IsFishburn word ∧ _)
  simp only [EggeFishburnTenNine.isFishburn, FishburnDefs.IsFishburn, occurs_iff]

private theorem classicalAvoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburnTenNine.classicalAvoiders n patterns =
      FishburnClassicalDefs.classicalAvoiders n patterns := by
  ext word
  change (word.Perm (List.range' 1 n) ∧
      ∀ pattern ∈ patterns, ¬ EggeFishburnTenNine.occurs pattern word) ↔
    (word.Perm (List.range' 1 n) ∧
      ∀ pattern ∈ patterns,
        ¬ D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word)
  simp only [occurs_iff]

private theorem claim_eq : wishpool_target_prop = FishburnClassicalDefs.claim109 := by
  unfold wishpool_target_prop FishburnClassicalDefs.claim109
  simp only [fishburnAvoiders_eq, classicalAvoiders_eq]

theorem wishpool_solution : wishpool_target_prop :=
  claim_eq.symm ▸ FishburnTenNine.result
