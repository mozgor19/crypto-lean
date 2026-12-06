import CryptoLean.Common.BitStrings

namespace CryptoLean

theorem mask_ciphertext_delta (m mask delta : Bits n) :
    xorBits (xorBits (xorBits m mask) delta) mask = xorBits m delta := by
  funext i
  unfold xorBits
  cases m i <;> cases mask i <;> cases delta i <;> rfl

theorem mask_ciphertext_changes (c delta : Bits n) (nonzero : ∃ i, delta i = true) :
    xorBits c delta ≠ c := by
  rintro h
  obtain ⟨i, hd⟩ := nonzero
  have hi := congrFun h i
  change (c i ^^ delta i) = c i at hi
  cases hc : c i <;> simp [hc, hd] at hi

#print axioms mask_ciphertext_delta
#print axioms mask_ciphertext_changes

end CryptoLean
