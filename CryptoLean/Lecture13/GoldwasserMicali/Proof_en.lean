import Std

namespace CryptoLean

def gmExponent (b : Bool) : Nat := if b then 1 else 0

def gmEncrypt (n nonsquare r : Nat) (b : Bool) : Nat :=
  (r ^ 2 * nonsquare ^ gmExponent b) % n

def gmCombinedCoin (nonsquare r s : Nat) (b c : Bool) : Nat :=
  if b && c then r * s * nonsquare else r * s

theorem gm_xor_homomorphic (n nonsquare r s : Nat) (b c : Bool) :
    (gmEncrypt n nonsquare r b * gmEncrypt n nonsquare s c) % n =
      gmEncrypt n nonsquare (gmCombinedCoin nonsquare r s b c) (b ^^ c) := by
  unfold gmEncrypt
  rw [← Nat.mul_mod]
  cases b <;> cases c <;>
    simp only [gmCombinedCoin, gmExponent, Bool.false_and, Bool.true_and, Bool.xor_false,
      Bool.xor_true, Bool.not_true, Bool.not_false, Bool.false_eq_true, if_false,
      if_true, Nat.pow_zero, Nat.pow_one, Nat.mul_one, Nat.mul_pow] <;> try rfl
  all_goals
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
    congr 1
    ac_rfl

#print axioms gm_xor_homomorphic

end CryptoLean
