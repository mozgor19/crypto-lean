import CryptoLean.Common.Group

namespace CryptoLean
open GroupLaw

theorem power_multiple_of_order {G : Type u} [GroupLaw G] (g : G) (order q : Nat)
    (period : power g order = 1) :
    power g (q * order) = 1 := by
  induction q with
  | zero => simp [power]
  | succ q ih =>
    rw [Nat.succ_mul, power_add, ih, period, one_mul]

theorem rsa_group_power_inverse {G : Type u} [GroupLaw G] (g : G) (order e d q : Nat)
    (period : power g order = 1) (inverse : e * d = 1 + q * order) :
    power (power g e) d = g ∧ power (power g d) e = g := by
  have h : power g (e * d) = g := by
    rw [inverse, power_add, power_multiple_of_order g order q period, mul_one]
    exact one_mul g
  constructor
  · rw [power_mul]
    exact h
  · rw [power_mul, Nat.mul_comm d e]
    exact h

#print axioms power_multiple_of_order
#print axioms rsa_group_power_inverse

end CryptoLean
