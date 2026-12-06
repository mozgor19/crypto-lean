import CryptoLean.Common.BitStrings

namespace CryptoLean

/-- The RSA operation is represented as a permutation with its inverse.
The correctness equation does not require random-oracle security. -/
theorem rsa_rom_pad_correct (forward : R → Y) (inverse : Y → R) (oracle : R → Bits n)
    (leftInverse : ∀ x, inverse (forward x) = x) (r : R) (message : Bits n) :
    xorBits (xorBits message (oracle r)) (oracle (inverse (forward r))) = message := by
  rw [leftInverse, xorBits_cancel_right]

theorem fdh_programmed_signature_correct (forward : R → Y) (programmedHash : M → Y)
    (message : M) (root : R) (programmed : programmedHash message = forward root) :
    forward root = programmedHash message :=
  programmed.symm

#print axioms rsa_rom_pad_correct
#print axioms fdh_programmed_signature_correct

end CryptoLean
