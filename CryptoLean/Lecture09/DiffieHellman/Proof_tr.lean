import CryptoLean.Common.Group

namespace CryptoLean
open GroupLaw

theorem diffie_hellman_agreement {G : Type u} [GroupLaw G] (g : G) (a b : Nat) :
    power (power g a) b = power (power g b) a := by
  rw [power_mul, power_mul, Nat.mul_comm a b]

#print axioms diffie_hellman_agreement

end CryptoLean
