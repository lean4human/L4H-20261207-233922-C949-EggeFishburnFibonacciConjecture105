import Mathlib

/-- Egge's Fishburn condition on a one-line permutation with zero-based positions. -/
def EggeFishburn105.IsFishburn (p : List ℕ) : Prop :=
  ∀ i j, i + 1 < j → j < p.length →
    ¬ (p.getD i 0 = p.getD j 0 + 1 ∧ p.getD i 0 < p.getD (i + 1) 0)

/-- A classical pattern on ranks 1 through its maximum occurs as a subsequence
    after replacing its ranks by strictly increasing values. -/
def EggeFishburn105.Occurs (pattern p : List ℕ) : Prop :=
  let k := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ r, 1 ≤ r → r < k → value r < value (r + 1)) ∧
    (∀ r, 1 ≤ r → r ≤ k → value r ∈ p) ∧
    (pattern.map value).Sublist p

/-- The Fishburn permutations of 1 through n avoiding every listed pattern. -/
def EggeFishburn105.avoiders (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧ EggeFishburn105.IsFishburn p ∧
    ∀ σ ∈ patterns, ¬ EggeFishburn105.Occurs σ p}

/-- Egge, arXiv:2208.01484v1, Conjecture 10.5. Egge's F₀ = F₁ = 1
    shifts F_(2n−2) to Nat.fib (2 * n - 1) for n ≥ 1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (EggeFishburn105.avoiders n [[1, 3, 2, 4], [1, 4, 2, 3]]).ncard =
      Nat.fib (2 * n - 1) ∧
    (EggeFishburn105.avoiders n [[1, 3, 2, 4], [3, 1, 2, 4]]).ncard =
      Nat.fib (2 * n - 1)
