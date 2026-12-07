import CryptoLean.Common.FiniteExperiment
import CryptoLean.Lecture01.YerineKoyma.Proof

namespace CryptoLean

theorem substitution_frequency [DecidableEq α] [DecidableEq β]
    (enc : α → β) (dec : β → α) (inverse : ∀ x, dec (enc x) = x)
    (message : List α) (letter : α) :
    outcomeCount (message.map enc) (enc letter) = outcomeCount message letter := by
  unfold outcomeCount
  rw [List.count_eq_countP, List.countP_map, List.count_eq_countP]
  apply List.countP_congr
  intro x _
  simpa only [Function.comp_apply, beq_iff_eq] using
    substitution_preserves_equality enc dec inverse x letter

#print axioms substitution_frequency

end CryptoLean
