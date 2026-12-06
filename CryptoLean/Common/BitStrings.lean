import Std

namespace CryptoLean

abbrev Bits (n : Nat) := Fin n → Bool

def xorBits (x y : Bits n) : Bits n := fun i => x i ^^ y i

@[simp] theorem xorBits_cancel_right (x k : Bits n) :
    xorBits (xorBits x k) k = x := by
  funext i
  unfold xorBits
  cases x i <;> cases k i <;> rfl

theorem xorBits_solve (m c k : Bits n) :
    xorBits m k = c ↔ k = xorBits m c := by
  constructor
  · intro h
    funext i
    have hi := congrFun h i
    change (m i ^^ k i) = c i at hi
    change k i = (m i ^^ c i)
    cases hm : m i <;> cases hk : k i <;> cases hc : c i <;> simp_all
  · rintro rfl
    funext i
    unfold xorBits
    cases m i <;> cases c i <;> rfl

theorem xorBits_same_mask (m₀ m₁ k : Bits n) :
    xorBits (xorBits m₀ k) (xorBits m₁ k) = xorBits m₀ m₁ := by
  funext i
  unfold xorBits
  cases m₀ i <;> cases m₁ i <;> cases k i <;> rfl

#print axioms xorBits_cancel_right
#print axioms xorBits_solve
#print axioms xorBits_same_mask

end CryptoLean
