import Std

namespace CryptoLean

theorem substitution_correct {α : Type u} {β : Type v} (enc : α → β) (dec : β → α)
    (inverse : ∀ x, dec (enc x) = x) (message : List α) :
    (message.map enc).map dec = message := by
  induction message with
  | nil => rfl
  | cons symbol rest ih =>
      simp [inverse symbol, ih]

theorem substitution_preserves_equality {α : Type u} {β : Type v} (enc : α → β) (dec : β → α)
    (inverse : ∀ x, dec (enc x) = x) (x y : α) :
    enc x = enc y ↔ x = y := by
  constructor
  · intro h
    simpa only [inverse] using congrArg dec h
  · exact congrArg enc

#print axioms substitution_correct
#print axioms substitution_preserves_equality

end CryptoLean
