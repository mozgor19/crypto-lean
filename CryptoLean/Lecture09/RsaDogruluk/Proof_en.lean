import Std
import CryptoLean.Lecture07.CinKalan.Proof

namespace CryptoLean

theorem modular_power_congr (x y m : Nat) (same : x % m = y % m) (a : Nat) :
    x ^ a % m = y ^ a % m := by
  induction a with
  | zero => rfl
  | succ a ih =>
    rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_mod (x ^ a) x, Nat.mul_mod (y ^ a) y, ih, same]

theorem rsa_modular_correct (m value e d order q : Nat)
    (modulus : 1 < m) (reduced : value < m)
    (period : value ^ order % m = 1)
    (inverse : e * d = 1 + q * order) :
    ((value ^ e % m) ^ d) % m = value := by
  have hpow := modular_power_congr (value ^ e % m) (value ^ e) m (Nat.mod_mod ..) d
  rw [hpow, ← Nat.pow_mul, inverse, Nat.pow_add, Nat.pow_one, Nat.pow_mul']
  have hperiod := modular_power_congr (value ^ order) 1 m
    (by simpa [Nat.mod_eq_of_lt modulus] using period) q
  rw [Nat.mul_mod value, hperiod, Nat.one_pow, Nat.mod_eq_of_lt modulus]
  simp [Nat.mod_eq_of_lt reduced]

theorem rsa_local_remainder (n p e d a t : Nat)
    (primeSize : 1 < p) (divides : p ∣ n) (epos : 0 < e) (dpos : 0 < d)
    (ed : e * d = 1 + t * (p - 1))
    (fermat : a % p ≠ 0 → (a % p) ^ (p - 1) % p = 1) :
    ((a ^ e % n) ^ d) % p = a % p := by
  have inner : a ^ e % n % p = (a % p) ^ e % p := by
    rw [Nat.mod_mod_of_dvd _ divides]
    exact modular_power_congr a (a % p) p (Nat.mod_mod _ _).symm e
  have innerReduced : a ^ e % n % p = ((a % p) ^ e % p) % p := by
    rw [Nat.mod_mod, inner]
  rw [modular_power_congr (a ^ e % n) ((a % p) ^ e % p) p innerReduced d]
  by_cases h : a % p = 0
  · simp [h, Nat.zero_pow epos, Nat.zero_pow dpos]
  · exact rsa_modular_correct p (a % p) e d (p - 1) t primeSize
      (Nat.mod_lt a (by omega)) (fermat h) ed

/-- RSA recombination includes zero residues on either prime factor.
Fermat's theorem on the two nonzero residue cases is an explicit input. -/
theorem rsa_all_residues_crt (p q e d a t : Nat)
    (hp : 1 < p) (hq : 1 < q) (coprime : p.gcd q = 1)
    (epos : 0 < e) (dpos : 0 < d)
    (ed : e * d = 1 + t * ((p - 1) * (q - 1)))
    (fermatP : a % p ≠ 0 → (a % p) ^ (p - 1) % p = 1)
    (fermatQ : a % q ≠ 0 → (a % q) ^ (q - 1) % q = 1) :
    ((a ^ e % (p * q)) ^ d) % (p * q) = a % (p * q) := by
  have edp : e * d = 1 + (t * (q - 1)) * (p - 1) := by
    rw [ed]
    congr 1
    ac_rfl
  have edq : e * d = 1 + (t * (p - 1)) * (q - 1) := by
    rw [ed, Nat.mul_assoc]
  have atP := rsa_local_remainder (p * q) p e d a (t * (q - 1))
    hp (Nat.dvd_mul_right p q) epos dpos edp fermatP
  have atQ := rsa_local_remainder (p * q) q e d a (t * (p - 1))
    hq (Nat.dvd_mul_left q p) epos dpos edq fermatQ
  have castP : (((a ^ e % (p * q)) ^ d : Nat) : Int) % (p : Int) =
      (a : Int) % (p : Int) := congrArg Int.ofNat atP
  have castQ : (((a ^ e % (p * q)) ^ d : Nat) : Int) % (q : Int) =
      (a : Int) % (q : Int) := congrArg Int.ofNat atQ
  have result := (crt_same_remainder p q _ _ coprime).2 ⟨castP, castQ⟩
  exact Int.ofNat_inj.mp result

#print axioms modular_power_congr
#print axioms rsa_modular_correct
#print axioms rsa_local_remainder
#print axioms rsa_all_residues_crt

end CryptoLean
