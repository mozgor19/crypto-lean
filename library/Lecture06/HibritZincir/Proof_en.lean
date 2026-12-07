import Std

namespace CryptoLean

/-- Acceptance counts of hybrids with a common denominator telescope.
Adjacent differences are bounded in both directions. -/
theorem hybrid_chain_bound (scores : Nat → Int) (bound : Int)
    (close : ∀ i, -bound ≤ scores (i + 1) - scores i ∧ scores (i + 1) - scores i ≤ bound)
    (n : Nat) :
    -((n : Int) * bound) ≤ scores n - scores 0 ∧
      scores n - scores 0 ≤ (n : Int) * bound := by
  induction n with
  | zero => simp
  | succ n ih =>
    have step := close n
    change -(((n : Int) + 1) * bound) ≤ scores (n + 1) - scores 0 ∧
      scores (n + 1) - scores 0 ≤ ((n : Int) + 1) * bound
    rw [Int.add_mul, Int.one_mul]
    omega

#print axioms hybrid_chain_bound

end CryptoLean
