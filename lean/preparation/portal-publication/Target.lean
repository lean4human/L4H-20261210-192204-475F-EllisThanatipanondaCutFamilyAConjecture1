import Mathlib

open scoped BigOperators

/-- The least natural number missing from the set of option values. -/
noncomputable def cutFamilyATargetMex (S : Set ℕ) : ℕ :=
  sInf Sᶜ

/-- The nim-value of a single pile in normal-play CUT with cut-set `C`. -/
noncomputable def cutFamilyATargetG (C : Set ℕ) (n : ℕ) : ℕ :=
  cutFamilyATargetMex
    {g | ∃ d ∈ C, ∃ o : Fin (d + 1) → ℕ, (∀ i, 1 ≤ o i) ∧ ∑ i, o i = n ∧
      g = (List.ofFn fun i => if o i < n then cutFamilyATargetG C (o i)
        else 0).foldr (· ^^^ ·) 0}
termination_by n

/-- Ellis–Thanatipanonda, arXiv:2203.02457v1, §7, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ X Y : Set ℕ, X.Nonempty → (∀ x ∈ X, Even x ∧ 4 ≤ x) →
    (Y = ∅ ∨ (Y.Nonempty ∧ ∀ y ∈ Y, Odd y ∧ 5 ≤ y)) →
    ∀ c : ℕ, 2 * c = sInf X → ∀ n : ℕ, 1 ≤ n →
      cutFamilyATargetG ({1, 3} ∪ X ∪ Y) n =
        2 * ((n - 1) / (2 * c)) + (n - 1) % 2
