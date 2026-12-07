import CryptoLean.Lecture02.TekKullanimlikPed.Proof
import CryptoLean.Lecture03.DeterministikSifreleme.Proof

namespace CryptoLean

theorem otp_one_vs_two [DecidableEq (Bits n)] (keys : List (Bits n))
    (nodup : keys.Nodup) (complete : ∀ k, k ∈ keys) (m₀ m₁ : Bits n)
    (different : m₀ ≠ m₁) :
    (∀ c, outcomeCount (keys.map (xorBits m₀)) c = outcomeCount (keys.map (xorBits m₁)) c) ∧
    (∀ (key : Bits n) (b : Bool),
      decide (xorBits m₀ key ≠ xorBits (if b then m₁ else m₀) key) = b) := by
  refine ⟨fun c => ?_, ?_⟩
  · rw [otp_ciphertext_count keys nodup complete m₀ c,
      otp_ciphertext_count keys nodup complete m₁ c]
  · intro key b
    exact deterministic_cpa_guess (fun k m => xorBits m k) (fun k c => xorBits c k)
      (fun k => fun m => otp_correct m k) key m₀ m₁ different b

#print axioms otp_one_vs_two

end CryptoLean
