-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenFive

namespace EggeFishburn105

open D5.S3.Combinatorics
open D5.S3.Combinatorics.Fishburn

theorem isFishburn_iff_upstream (p : List ℕ) :
    IsFishburn p ↔ FishburnDefs.IsFishburn p := by
  constructor
  · intro hp i j hgap hj ⟨heq, hasc⟩
    exact hp i j hgap hj ⟨heq, heq.symm ▸ hasc⟩
  · intro hp i j hgap hj ⟨heq, hasc⟩
    exact hp i j hgap hj ⟨heq, heq ▸ hasc⟩

theorem occurs_iff_upstream (pattern p : List ℕ) :
    Occurs pattern p ↔ Nonnesting.NonnestingDefs.Occurs pattern p := by
  simp [Occurs, Nonnesting.NonnestingDefs.Occurs, Nonnesting.NonnestingDefs.letters,
    ArrowWilfDefs.Contains]

theorem avoiders_eq_upstream (n : ℕ) (patterns : List (List ℕ)) :
    avoiders n patterns = FishburnDefs.avoiders n patterns := by
  ext p
  simp [avoiders, FishburnDefs.avoiders, isFishburn_iff_upstream, occurs_iff_upstream]

theorem target_iff_upstream : wishpool_target_prop ↔ FishburnDefs.claim105 := by
  simp only [wishpool_target_prop, FishburnDefs.claim105, avoiders_eq_upstream]

end EggeFishburn105

theorem wishpool_solution : wishpool_target_prop :=
  EggeFishburn105.target_iff_upstream.mpr
    D5.S3.Combinatorics.Fishburn.FishburnTenFive.result
