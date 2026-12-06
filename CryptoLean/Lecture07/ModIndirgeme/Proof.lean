import Std

namespace CryptoLean

theorem reduce_through_multiple (x n p : Int) (divides : p ∣ n) :
    (x % n) % p = x % p :=
  Int.emod_emod_of_dvd x divides

theorem reduce_reverse_counterexample :
    ∃ x n p : Int, 0 < p ∧ p < n ∧ p ∣ n ∧ (x % p) % n ≠ x % n :=
  ⟨3, 6, 3, by decide, by decide, ⟨2, rfl⟩, by decide⟩

#print axioms reduce_through_multiple
#print axioms reduce_reverse_counterexample

end CryptoLean
