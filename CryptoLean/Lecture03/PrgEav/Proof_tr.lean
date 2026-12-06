import CryptoLean.Lecture02.TekKullanimlikPed.Proof
import CryptoLean.Lecture02.AyirtEdilemezlik.Proof

namespace CryptoLean

/-- PRG ayırt edicisi girdisini şifreleme maskesi olarak kullanır ve bağımsız meydan okuma bitinin doğru tahmin edilip edilmediğini döndürür. -/
def maskDistinguisher (left right : Bits n) (guess : Bits n → Bool) (mask : Bits n)
    (challenge : Bool) : Bool :=
  guess (xorBits (if challenge then right else left) mask) == challenge

theorem mask_distinguisher_count (masks : List (Bits n))
    (left right : Bits n) (guess : Bits n → Bool) :
    eventCount masks (fun k => maskDistinguisher left right guess k false) +
      eventCount masks (fun k => maskDistinguisher left right guess k true) =
    guessCount (masks.map (xorBits left)) (masks.map (xorBits right)) guess := by
  unfold guessCount eventCount maskDistinguisher
  rw [List.countP_map, List.countP_map]
  congr 1
  · apply List.countP_congr
    intro k _
    cases guess (xorBits left k) <;> simp_all
  · apply List.countP_congr
    intro k _
    cases guess (xorBits right k) <;> simp_all

theorem uniform_mask_success_half [DecidableEq (Bits n)] (masks : List (Bits n))
    (noDup : masks.Nodup) (complete : ∀ k, k ∈ masks)
    (left right : Bits n) (guess : Bits n → Bool) :
    guessCount (masks.map (xorBits left)) (masks.map (xorBits right)) guess = masks.length := by
  have hne : masks ≠ [] := by
    intro h
    simpa [h] using complete (fun _ => false)
  have counts : ∀ c, outcomeCount (masks.map (xorBits left)) c =
      outcomeCount (masks.map (xorBits right)) c := by
    intro c
    rw [otp_ciphertext_count masks noDup complete left c,
      otp_ciphertext_count masks noDup complete right c]
  simpa only [List.length_map] using
    (challenge_half_iff_same_distribution (masks.map (xorBits left))
      (masks.map (xorBits right)) (by simp) (by simpa) |>.2 counts) guess

#print axioms mask_distinguisher_count
#print axioms uniform_mask_success_half

end CryptoLean
