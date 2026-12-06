import CryptoLean.Common.Group

namespace CryptoLean
open GroupLaw

theorem bilinear_power {G H T : Type} [GroupLaw G] [GroupLaw H] [GroupLaw T]
    (pairing : G → H → T)
    (leftUnit : ∀ y, pairing 1 y = 1)
    (rightUnit : ∀ x, pairing x 1 = 1)
    (leftMul : ∀ a a' b, pairing (a * a') b = pairing a b * pairing a' b)
    (rightMul : ∀ a b b', pairing a (b * b') = pairing a b * pairing a b')
    (g : G) (h : H) (a b : Nat) :
    pairing (power g a) (power h b) = power (pairing g h) (a * b) := by
  have left (n : Nat) (y : H) : pairing (power g n) y = power (pairing g y) n := by
    induction n with
    | zero => exact leftUnit y
    | succ n ih =>
      change pairing (power g n * g) y = power (pairing g y) n * pairing g y
      rw [leftMul, ih]
  have right : pairing g (power h b) = power (pairing g h) b := by
    induction b with
    | zero => exact rightUnit g
    | succ b ih =>
      change pairing g (power h b * h) = power (pairing g h) b * pairing g h
      rw [rightMul, ih]
  rw [left, right, power_mul, Nat.mul_comm b a]

#print axioms bilinear_power

end CryptoLean
