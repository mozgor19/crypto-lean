import Std

namespace CryptoLean

theorem trapdoor_bit_correct (f : X → Y) (invert : Y → X) (hc : X → Bool)
    (leftInverse : ∀ x, invert (f x) = x) (x : X) (message : Bool) :
    ((hc x ^^ message) ^^ hc (invert (f x))) = message := by
  rw [leftInverse]
  cases hc x <;> cases message <;> rfl

#print axioms trapdoor_bit_correct

end CryptoLean
