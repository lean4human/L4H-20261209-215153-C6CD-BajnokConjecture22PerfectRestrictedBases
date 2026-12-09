import Mathlib

open scoped BigOperators

/-- Each element is the sum of exactly one subset of size at most `s`. -/
def bajnokConjecture22PerfectRestrictedBasis {G : Type*} [AddCommGroup G] [DecidableEq G]
    (s : ℕ) (A : Finset G) : Prop :=
  ∀ g : G, ∃! T : Finset G, T ⊆ A ∧ T.card ≤ s ∧ ∑ x ∈ T, x = g

/-- Bajnok's Conjecture 22 as printed in arXiv:2211.01893v1, p. 10. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (m s : ℕ),
    2 ≤ m → 2 ≤ s →
      ((∃ A : Finset G, A.card = m ∧ bajnokConjecture22PerfectRestrictedBasis s A) ↔
        (Nat.card G = 2 ^ m ∨
          Nonempty (G ≃+ ZMod (2 ^ (s + 1) - 1)) ∨
          Nonempty (G ≃+ (Fin (2 * s) → ZMod 2)) ∨
          Nonempty (G ≃+ ((Fin (2 * s - 2) → ℤ) × ZMod 4))))
