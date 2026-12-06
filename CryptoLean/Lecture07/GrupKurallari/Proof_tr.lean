import CryptoLean.Common.Group

namespace CryptoLean
open GroupLaw

variable {G : Type u} [GroupLaw G]

theorem group_identity_unique (e : G) (right_unit : ∀ a, a * e = a) : e = 1 :=
  (one_mul e).symm.trans (right_unit 1)

theorem group_inverse_unique (a b : G) (left_inverse : b * a = 1) : b = inv a := by
  calc
    b = b * (a * inv a) := by rw [mul_inv, mul_one]
    _ = inv a := by rw [← assoc, left_inverse, one_mul]

theorem group_cancel_right (a b c : G) (eq : a * c = b * c) : a = b := by
  have h := congrArg (· * inv c) eq
  simpa only [assoc, mul_inv, mul_one] using h

#print axioms group_identity_unique
#print axioms group_inverse_unique
#print axioms group_cancel_right

end CryptoLean
