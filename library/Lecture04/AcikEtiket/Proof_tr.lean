import Std

namespace CryptoLean

def taggedWithBit (tag : M → T) (publicBit : M → Bool) (m : M) : T × Bool :=
  (tag m, publicBit m)

def verifyWithBit (verify : M → T → Bool) (publicBit : M → Bool)
    (m : M) (supplied : T × Bool) : Bool :=
  verify m supplied.1 && (supplied.2 == publicBit m)

theorem auxiliary_message_bit_preserves_validity (verify : M → T → Bool) (publicBit : M → Bool)
    (m : M) (tag : T) :
    verifyWithBit verify publicBit m (tag, publicBit m) = verify m tag := by
  simp [verifyWithBit]

theorem auxiliary_message_bit_forgery_projection (verify : M → T → Bool) (publicBit : M → Bool)
    (m : M) (supplied : T × Bool) (valid : verifyWithBit verify publicBit m supplied) :
    verify m supplied.1 := (Bool.and_eq_true_iff.mp valid).1

theorem encrypt_and_authenticate_exposes_bit (enc : M → C) (tag : M → T)
    (publicBit : M → Bool) (m : M) :
    (enc m, taggedWithBit tag publicBit m).2.2 = publicBit m := rfl

#print axioms auxiliary_message_bit_preserves_validity
#print axioms auxiliary_message_bit_forgery_projection
#print axioms encrypt_and_authenticate_exposes_bit

end CryptoLean
