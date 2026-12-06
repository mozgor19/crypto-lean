import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- A.8 in count form. The two conditional probabilities have the same
joint numerator, with their respective positive event counts as denominators. -/
theorem bayes_cross_product (outcomes : List α) (p q : α → Bool)
    (hitP : 0 < eventCount outcomes p) (hitQ : 0 < eventCount outcomes q) :
    eventCount outcomes (fun x => p x && q x) *
        (eventCount outcomes p * eventCount outcomes q) =
      (eventCount outcomes (fun x => q x && p x) * eventCount outcomes p) *
        eventCount outcomes q ∧
    0 < eventCount outcomes p * eventCount outcomes q := by
  constructor
  · simp only [Bool.and_comm (p _) (q _), Nat.mul_assoc]
  · exact Nat.mul_pos hitP hitQ

theorem union_bound (outcomes : List α) (p q : α → Bool) :
    eventCount outcomes (fun x => p x || q x) ≤
      eventCount outcomes p + eventCount outcomes q :=
  count_union_le outcomes p q

#print axioms bayes_cross_product
#print axioms union_bound

end CryptoLean
