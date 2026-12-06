import Std

namespace CryptoLean

class GroupLaw (G : Type u) extends Mul G, OfNat G 1 where
  inv : G → G
  assoc (a b c : G) : (a * b) * c = a * (b * c)
  one_mul (a : G) : 1 * a = a
  mul_one (a : G) : a * 1 = a
  inv_mul (a : G) : inv a * a = 1
  mul_inv (a : G) : a * inv a = 1

namespace GroupLaw

variable {G : Type u} [GroupLaw G]

def power (g : G) : Nat → G
  | 0 => 1
  | n + 1 => power g n * g

theorem power_add (g : G) (a b : Nat) :
    power g (a + b) = power g a * power g b := by
  induction b with
  | zero => exact (mul_one _).symm
  | succ b ih =>
    change power g (a + b) * g = power g a * (power g b * g)
    rw [ih, assoc]

theorem power_mul (g : G) (a b : Nat) :
    power (power g a) b = power g (a * b) := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change power (power g a) b * power g a = power g (a * (b + 1))
    rw [Nat.mul_succ, power_add, ih]

#print axioms power_add
#print axioms power_mul

end GroupLaw
end CryptoLean
