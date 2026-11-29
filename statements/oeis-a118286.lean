import Mathlib.Data.Set.Finite.Basic

/-!
# OEIS A118286

Sources: https://oeis.org/A118286, https://oeis.org/A118278 and https://oeis.org/A118282.
See also https://arxiv.org/abs/1607.06573 for the generalized polygonal polynomial.
The interpretation of the two exception conditions follows @AlfredMelson's desk notes.
-/

namespace OMA.S_oeis_a118286

/-- The order-`m` polygonal number with integer index `k`. -/
def polygonal (m : ℕ) (k : ℤ) : ℤ :=
  (((m : ℤ) - 2) * k ^ 2 - ((m : ℤ) - 4) * k) / 2

/-- The ordinary exceptions for three summands, with nonnegative indices. -/
def ordinaryExceptions (m : ℕ) : Set ℕ :=
  {n | ¬ ∃ a b c : ℕ, (n : ℤ) = polygonal m a + polygonal m b + polygonal m c}

/-- The generalized exceptions for three summands, with arbitrary integer indices. -/
def generalizedExceptions (m : ℕ) : Set ℕ :=
  {n | ¬ ∃ a b c : ℤ, (n : ℤ) = polygonal m a + polygonal m b + polygonal m c}

/-- The stated residue classes characterize simultaneous infinitude of the two exception sets. -/
theorem main : ∀ m : ℕ, 3 ≤ m →
    ((m % 4 = 0 ∨ m % 12 = 2) ↔
      (ordinaryExceptions m).Infinite ∧ (generalizedExceptions m).Infinite) := by
  sorry

end OMA.S_oeis_a118286
