import CryptoLean.Common.Group

namespace CryptoLean
open GroupLaw

theorem discrete_log_solves_cdh {G : Type u} [GroupLaw G] (g : G)
    (discreteLog : G → Nat) (recovers : ∀ a, power g (discreteLog (power g a)) = power g a)
    (a b : Nat) :
    power (power g b) (discreteLog (power g a)) = power g (a * b) := by
  rw [power_mul, Nat.mul_comm b, ← power_mul, recovers, power_mul]

theorem cdh_solves_ddh {G : Type u} [GroupLaw G] [DecidableEq G] (g : G)
    (compute : G → G → G) (exactProduct : ∀ a b, compute (power g a) (power g b) = power g (a * b))
    (a b : Nat) (candidate : G) :
    decide (compute (power g a) (power g b) = candidate) = true ↔
      power g (a * b) = candidate := by
  rw [exactProduct, decide_eq_true_eq]

#print axioms discrete_log_solves_cdh
#print axioms cdh_solves_ddh

end CryptoLean
