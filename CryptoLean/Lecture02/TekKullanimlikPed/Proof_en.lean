import CryptoLean.Common.BitStrings
import CryptoLean.Common.BitEnumeration

namespace CryptoLean

theorem otp_correct (m k : Bits n) : xorBits (xorBits m k) k = m :=
  xorBits_cancel_right m k

theorem otp_unique_key (m c : Bits n) :
    ∃ k : Bits n, xorBits m k = c ∧ ∀ k', xorBits m k' = c → k' = k := by
  refine ⟨xorBits m c, (xorBits_solve m c _).2 rfl, ?_⟩
  intro k h
  exact (xorBits_solve m c k).1 h

/-- Reindex the full uniform key ensemble from one fixed message to another. -/
def otpReindex (m₀ m₁ : Bits n) (k : Bits n) : Bits n :=
  xorBits m₁ (xorBits m₀ k)

theorem otp_reindex_ciphertext (m₀ m₁ k : Bits n) :
    xorBits m₁ (otpReindex m₀ m₁ k) = xorBits m₀ k :=
  (xorBits_solve m₁ (xorBits m₀ k) _).2 rfl

theorem otp_reindex_inverse (m₀ m₁ k : Bits n) :
    otpReindex m₁ m₀ (otpReindex m₀ m₁ k) = k := by
  change xorBits m₀ (xorBits m₁ (otpReindex m₀ m₁ k)) = k
  rw [otp_reindex_ciphertext m₀ m₁ k]
  exact ((xorBits_solve m₀ (xorBits m₀ k) k).1 rfl).symm

theorem otp_uniform_key_coupling (m₀ m₁ : Bits n) :
    ∃ f g : Bits n → Bits n,
      (∀ k, g (f k) = k) ∧
      (∀ k, f (g k) = k) ∧
      (∀ k, xorBits m₁ (f k) = xorBits m₀ k) :=
  ⟨otpReindex m₀ m₁, otpReindex m₁ m₀,
    otp_reindex_inverse m₀ m₁, otp_reindex_inverse m₁ m₀,
    otp_reindex_ciphertext m₀ m₁⟩

/-- Every fixed ciphertext has exactly one occurrence in the uniform key
experiment, represented by any duplicate-free complete key enumeration. -/
theorem otp_ciphertext_count [DecidableEq (Bits n)] (keys : List (Bits n))
    (nodup : keys.Nodup) (complete : ∀ k, k ∈ keys) (m c : Bits n) :
    outcomeCount (keys.map (xorBits m)) c = 1 := by
  rw [count_map_eq_count_preimage keys (xorBits m) (xorBits m c) c
    (xorBits_solve m c)]
  exact count_eq_one_of_nodup nodup (complete _)

/-- The exact probability is represented as one favorable draw out of
the total number of equally likely keys, including at length zero. -/
theorem otp_perfect_secrecy [DecidableEq (Bits n)] (m c : Bits n) :
    outcomeCount ((allBits n).map (xorBits m)) c = 1 ∧ (allBits n).length = 2 ^ n :=
  ⟨otp_ciphertext_count (allBits n) (all_bits_nodup n) (all_bits_complete n) m c,
    all_bits_length n⟩

#print axioms otp_correct
#print axioms otp_unique_key
#print axioms otp_reindex_ciphertext
#print axioms otp_reindex_inverse
#print axioms otp_uniform_key_coupling
#print axioms otp_ciphertext_count
#print axioms otp_perfect_secrecy

end CryptoLean
