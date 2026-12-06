import CryptoLean.Lecture03.PrgEav.Proof
import CryptoLean.Lecture03.IhmalEdilebilir.Proof

namespace CryptoLean

def maskSuccess (outcomes : List (Bits n)) (left right : Bits n) (guess : Bits n → Bool) :=
  guessCount (outcomes.map (xorBits left)) (outcomes.map (xorBits right)) guess

def acceptanceAcrossBits (masks : List (Bits n)) (test : Bits n → Bool → Bool) : Nat :=
  eventCount masks (fun k => test k false) + eventCount masks (fun k => test k true)

def numeratorGap (real ideal : List (Bits n)) (test : Bits n → Bool → Bool) : Nat :=
  ((acceptanceAcrossBits real test : Int) * ideal.length -
    (acceptanceAcrossBits ideal test : Int) * real.length).natAbs

def halfBias (samples : List (Bits n)) (success : Nat) : Nat :=
  ((success : Int) - samples.length).natAbs

theorem eav_mask_gap_exact [DecidableEq (Bits n)] (real ideal : List (Bits n))
    (uniform : ideal.Nodup) (complete : ∀ k, k ∈ ideal)
    (left right : Bits n) (guess : Bits n → Bool) :
    numeratorGap real ideal (maskDistinguisher left right guess) =
      halfBias real (maskSuccess real left right guess) * ideal.length := by
  unfold numeratorGap acceptanceAcrossBits halfBias maskSuccess
  rw [mask_distinguisher_count, mask_distinguisher_count,
    uniform_mask_success_half ideal uniform complete left right guess,
    Int.mul_comm (ideal.length : Int) (real.length : Int),
    ← Int.sub_mul, Int.natAbs_mul]
  rfl

/-- Security inherited from the explicit PRG distinguishing test, with
denominators retained even when the two mask samplers have different sizes. -/
theorem eav_mask_bias_negligible [∀ n, DecidableEq (Bits n)]
    (real ideal : (n : Nat) → List (Bits n))
    (uniform : ∀ n, (ideal n).Nodup) (complete : ∀ n k, k ∈ ideal n)
    (left right : (n : Nat) → Bits n) (guess : (n : Nat) → Bits n → Bool)
    (secure : Negligible
      (fun n => numeratorGap (real n) (ideal n) (maskDistinguisher (left n) (right n) (guess n)))
      (fun n => 2 * (real n).length * (ideal n).length)) :
    Negligible (fun n => halfBias (real n) (maskSuccess (real n) (left n) (right n) (guess n)))
      (fun n => 2 * (real n).length) := by
  intro p
  obtain ⟨threshold, eventually⟩ := secure p
  refine ⟨threshold, ?_⟩
  intro n hn
  have h := eventually n hn
  change numeratorGap (real n) (ideal n) (maskDistinguisher (left n) (right n) (guess n)) *
    n ^ p ≤ 2 * (real n).length * (ideal n).length at h
  rw [eav_mask_gap_exact (real n) (ideal n) (uniform n) (complete n)] at h
  have positive : 0 < (ideal n).length := List.length_pos_of_mem (complete n (fun _ => false))
  have rearranged :
      halfBias (real n) (maskSuccess (real n) (left n) (right n) (guess n)) *
        n ^ p * (ideal n).length ≤ 2 * (real n).length * (ideal n).length := by
    simpa only [Nat.mul_assoc, Nat.mul_comm (n ^ p) ((ideal n).length)] using h
  exact Nat.le_of_mul_le_mul_right rearranged positive

#print axioms eav_mask_gap_exact
#print axioms eav_mask_bias_negligible

end CryptoLean
