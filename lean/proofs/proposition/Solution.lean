-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenFive

open D5.S3.Combinatorics
open D5.S3.Combinatorics.Fishburn

private theorem isFishburn_iff_upstream (p : List ℕ) :
    EggeFishburn105.IsFishburn p ↔ FishburnDefs.IsFishburn p := by
  constructor
  · intro hp i j hgap hj ⟨heq, hasc⟩
    exact hp i j hgap hj ⟨heq, heq.symm ▸ hasc⟩
  · intro hp i j hgap hj ⟨heq, hasc⟩
    exact hp i j hgap hj ⟨heq, heq ▸ hasc⟩

private theorem occurs_iff_upstream (pattern p : List ℕ) :
    EggeFishburn105.Occurs pattern p ↔ Nonnesting.NonnestingDefs.Occurs pattern p := by
  simp [EggeFishburn105.Occurs, Nonnesting.NonnestingDefs.Occurs, Nonnesting.NonnestingDefs.letters,
    ArrowWilfDefs.Contains]

private theorem avoiders_eq_upstream (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburn105.avoiders n patterns = FishburnDefs.avoiders n patterns := by
  ext p
  simp [EggeFishburn105.avoiders, FishburnDefs.avoiders, isFishburn_iff_upstream, occurs_iff_upstream]

private theorem target_iff_upstream : wishpool_target_prop ↔ FishburnDefs.claim105 := by
  simp only [wishpool_target_prop, FishburnDefs.claim105, avoiders_eq_upstream]

theorem wishpool_solution : wishpool_target_prop :=
  target_iff_upstream.mpr
    D5.S3.Combinatorics.Fishburn.FishburnTenFive.result
