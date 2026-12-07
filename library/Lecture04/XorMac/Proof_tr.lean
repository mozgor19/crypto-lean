import CryptoLean.Common.BitStrings

namespace CryptoLean

theorem xor_mac_diagonal_collision (tag : Bits n → T) (a b : Bits n) (distinct : a ≠ b) :
    (a, a) ≠ (b, b) ∧ tag (xorBits a a) = tag (xorBits b b) := by
  have same : xorBits a a = xorBits b b := by
    funext i
    unfold xorBits
    cases a i <;> cases b i <;> rfl
  exact ⟨fun h => distinct (congrArg Prod.fst h), congrArg tag same⟩

theorem xor_mac_reorder (tag : Bits n → T) (a b : Bits n) :
    tag (xorBits a b) = tag (xorBits b a) := by
  apply congrArg tag
  funext i
  unfold xorBits
  exact Bool.xor_comm _ _

#print axioms xor_mac_diagonal_collision
#print axioms xor_mac_reorder

end CryptoLean
