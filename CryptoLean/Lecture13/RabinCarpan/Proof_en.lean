import Std

namespace CryptoLean

theorem rabin_difference_factor (p q difference : Nat)
    (hp : 1 < p) (hq : 1 < q)
    (modP : p ∣ difference) (notModQ : ¬ q ∣ difference) :
    let factor := (p * q).gcd difference
    1 < factor ∧ factor < p * q ∧ factor ∣ p * q := by
  let factor := (p * q).gcd difference
  have hdvd : factor ∣ p * q := Nat.gcd_dvd_left _ _
  have hp_factor : p ∣ factor :=
    Nat.dvd_gcd (Nat.dvd_mul_right _ _) modP
  have pos : 0 < factor := Nat.gcd_pos_of_pos_left _ (Nat.mul_pos (by omega) (by omega))
  have hlt : p ≤ factor := Nat.le_of_dvd pos hp_factor
  have bound : factor ≤ p * q := Nat.le_of_dvd (Nat.mul_pos (by omega) (by omega)) hdvd
  have different : factor ≠ p * q := by
    intro h
    have source : factor ∣ difference := Nat.gcd_dvd_right _ _
    rw [h] at source
    exact notModQ (Nat.dvd_trans (Nat.dvd_mul_left _ _) source)
  exact ⟨by omega, by omega, hdvd⟩

#print axioms rabin_difference_factor

end CryptoLean
