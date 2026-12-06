import Std

namespace CryptoLean

theorem euclidean_division (a b : Int) (positive : 0 < b) :
    ∃ q r : Int, a = q * b + r ∧ 0 ≤ r ∧ r < b ∧
      (∀ q' r', a = q' * b + r' → 0 ≤ r' → r' < b → q' = q ∧ r' = r) := by
  refine ⟨a / b, a % b, (Int.ediv_add_emod' a b).symm,
    Int.emod_nonneg _ (Int.ne_of_gt positive), Int.emod_lt_of_pos _ positive, ?_⟩
  intro q r equation lower upper
  have remainder : a % b = r := by
    rw [equation, Int.add_comm, Int.add_mul_emod_self, Int.emod_eq_of_lt lower upper]
  have quotient : a / b = q := by
    rw [equation, Int.add_comm, Int.add_mul_ediv_right _ _ (Int.ne_of_gt positive),
      Int.ediv_eq_zero_of_lt lower upper, Int.zero_add]
  exact ⟨quotient.symm, remainder.symm⟩

theorem bezout_nat (a b : Nat) :
    ∃ x y : Int, x * (a : Int) + y * (b : Int) = (a.gcd b : Int) := by
  induction a using Nat.strongRecOn generalizing b with
  | ind a ih =>
    by_cases hz : a = 0
    · subst a
      exact ⟨0, 1, by simp⟩
    have ha : 0 < a := Nat.pos_of_ne_zero hz
    obtain ⟨x, y, h⟩ := ih (b % a) (Nat.mod_lt _ ha) a
    have hb : ((b % a : Nat) : Int) + (a : Int) * ((b / a : Nat) : Int) = (b : Int) := by
      exact_mod_cast Nat.mod_add_div b a
    refine ⟨y - x * ((b / a : Nat) : Int), x, ?_⟩
    rw [Nat.gcd_rec]
    have hr : ((b % a : Nat) : Int) = (b : Int) - ((b / a : Nat) : Int) * (a : Int) := by
      rw [Int.mul_comm (a : Int) ((b / a : Nat) : Int)] at hb
      omega
    rw [hr, Int.mul_sub, ← Int.mul_assoc] at h
    rw [Int.sub_mul, Int.add_comm, ← Int.add_sub_assoc, Int.add_comm (x * (b : Int)),
      Int.add_sub_assoc, Int.add_comm (y * (a : Int))]
    exact h

#print axioms euclidean_division
#print axioms bezout_nat

end CryptoLean
