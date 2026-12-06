import CryptoLean.Lecture07.OklidBolmesi.Proof

namespace CryptoLean

theorem bezout_min_positive (a b : Nat) (x y : Int)
    (positive : 0 < x * (a : Int) + y * (b : Int)) :
    (a.gcd b : Int) ≤ x * (a : Int) + y * (b : Int) := by
  have ha := Int.ofNat_dvd.mpr (Nat.gcd_dvd_left a b)
  have hb := Int.ofNat_dvd.mpr (Nat.gcd_dvd_right a b)
  exact Int.le_of_dvd positive (Int.dvd_add
    (Int.dvd_trans ha (Int.dvd_mul_left x (a : Int)))
    (Int.dvd_trans hb (Int.dvd_mul_left y (b : Int))))

theorem modular_inverse_iff_coprime (a m : Nat) (size : 1 < m) :
    (∃ b : Int, ((a : Int) * b) % (m : Int) = 1) ↔ a.gcd m = 1 := by
  have oneMod : (1 : Int) % (m : Int) = 1 := Int.emod_eq_of_lt (by decide) (by exact_mod_cast size)
  constructor
  · rintro ⟨b, hb⟩
    rw [← oneMod, Int.emod_eq_emod_iff_emod_sub_eq_zero, ← Int.dvd_iff_emod_eq_zero] at hb
    have dividesA := Int.ofNat_dvd.mpr (Nat.gcd_dvd_left a m)
    have dividesM := Int.ofNat_dvd.mpr (Nat.gcd_dvd_right a m)
    have d1 : (a.gcd m : Int) ∣ (a : Int) * b :=
      Int.dvd_trans dividesA (Int.dvd_mul_right _ _)
    have d2 : (a.gcd m : Int) ∣ (a : Int) * b - 1 := Int.dvd_trans dividesM hb
    have done : (a.gcd m : Int) ∣ (1 : Int) := by
      have h := Int.dvd_sub d1 d2
      have he : (a : Int) * b - ((a : Int) * b - 1) = 1 := by omega
      simpa only [he] using h
    have natDvd : a.gcd m ∣ (1 : Nat) := Int.ofNat_dvd.mp done
    exact Nat.dvd_one.mp natDvd
  · intro h
    obtain ⟨x, y, he⟩ := bezout_nat a m
    rw [h] at he
    change x * (a : Int) + y * (m : Int) = 1 at he
    refine ⟨x, ?_⟩
    have hm := congrArg (· % (m : Int)) he
    change (x * (a : Int) + y * (m : Int)) % (m : Int) = 1 % (m : Int) at hm
    rw [Int.add_mul_emod_self, oneMod] at hm
    rw [Int.mul_comm]
    exact hm

theorem coprime_divisibility_cancel {a b c : Nat} (coprime : a.gcd c = 1)
    (divides : c ∣ a * b) : c ∣ b := by
  rw [← Nat.dvd_gcd_mul_iff_dvd_mul, Nat.gcd_comm c a, coprime, Nat.one_mul] at divides
  exact divides

#print axioms bezout_min_positive
#print axioms modular_inverse_iff_coprime
#print axioms coprime_divisibility_cancel

end CryptoLean
