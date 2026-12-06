import Std

namespace CryptoLean

theorem paillier_binomial_expansion (n a : Nat) :
    ∃ k : Nat, (1 + n) ^ a = 1 + a * n + k * (n * n) := by
  induction a with
  | zero => exact ⟨0, by simp⟩
  | succ a ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨k + a + k * n, ?_⟩
    rw [Nat.pow_succ, hk, Nat.succ_mul]
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
    ac_rfl

theorem paillier_power_mod_square (n a : Nat) :
    (1 + n) ^ a % (n * n) = (1 + a * n) % (n * n) := by
  obtain ⟨k, hk⟩ := paillier_binomial_expansion n a
  simp [hk]

def paillierEncrypt (n message random : Nat) : Nat :=
  ((1 + n) ^ message * random ^ n) % (n * n)

theorem paillier_additive_ciphertexts (n m₀ m₁ r₀ r₁ : Nat) :
    (paillierEncrypt n m₀ r₀ * paillierEncrypt n m₁ r₁) % (n * n) =
      paillierEncrypt n (m₀ + m₁) (r₀ * r₁) := by
  unfold paillierEncrypt
  rw [Nat.pow_add, Nat.mul_pow, ← Nat.mul_mod]
  congr 1
  ac_rfl

#print axioms paillier_binomial_expansion
#print axioms paillier_power_mod_square
#print axioms paillier_additive_ciphertexts

end CryptoLean
