import CryptoLean.Lecture07.OklidBolmesi.Proof
import CryptoLean.Lecture07.ModIndirgeme.Proof

namespace CryptoLean

/-- The constructive existence direction of the Chinese remainder theorem. -/
theorem crt_representative (p q : Nat) (x y : Int) (coprime : p.gcd q = 1) :
    ∃ z : Int, z % (p : Int) = x % (p : Int) ∧ z % (q : Int) = y % (q : Int) := by
  obtain ⟨a, b, h⟩ := bezout_nat p q
  rw [coprime] at h
  change a * (p : Int) + b * (q : Int) = 1 at h
  let z := x * (b * (q : Int)) + y * (a * (p : Int))
  have product (v : Int) : v = v * (a * (p : Int)) + v * (b * (q : Int)) := by
    rw [← Int.mul_add, h, Int.mul_one]
  refine ⟨z, ?_, ?_⟩
  · have hz : z = x + (y - x) * a * (p : Int) := by
      have hx := product x
      unfold z
      rw [Int.sub_mul, Int.sub_mul, Int.mul_assoc y, Int.mul_assoc x]
      omega
    rw [hz, Int.add_mul_emod_self]
  · have hz : z = y + (x - y) * b * (q : Int) := by
      have hy := product y
      unfold z
      rw [Int.sub_mul, Int.sub_mul, Int.mul_assoc x, Int.mul_assoc y]
      omega
    rw [hz, Int.add_mul_emod_self]

theorem coprime_product_dvd (p q : Nat) (n : Int) (coprime : p.gcd q = 1)
    (hp : (p : Int) ∣ n) (hq : (q : Int) ∣ n) : (p : Int) * (q : Int) ∣ n := by
  obtain ⟨a, b, hab⟩ := bezout_nat p q
  rw [coprime] at hab
  change a * (p : Int) + b * (q : Int) = 1 at hab
  obtain ⟨s, hs⟩ := hp
  obtain ⟨t, ht⟩ := hq
  refine ⟨a * t + b * s, ?_⟩
  calc
    n = n * (a * (p : Int) + b * (q : Int)) := by rw [hab, Int.mul_one]
    _ = n * (a * (p : Int)) + n * (b * (q : Int)) := Int.mul_add _ _ _
    _ = ((q : Int) * t) * (a * (p : Int)) + ((p : Int) * s) * (b * (q : Int)) := by
      have he : n * (a * (p : Int)) = ((q : Int) * t) * (a * (p : Int)) :=
        congrArg (· * (a * (p : Int))) ht
      have hf : n * (b * (q : Int)) = ((p : Int) * s) * (b * (q : Int)) :=
        congrArg (· * (b * (q : Int))) hs
      rw [he, hf]
    _ = ((p : Int) * (q : Int)) * (a * t + b * s) := by
      rw [Int.mul_add]
      ac_rfl

theorem crt_same_remainder (p q : Nat) (x y : Int) (coprime : p.gcd q = 1) :
    x % ((p : Int) * (q : Int)) = y % ((p : Int) * (q : Int)) ↔
      x % (p : Int) = y % (p : Int) ∧ x % (q : Int) = y % (q : Int) := by
  simp only [Int.emod_eq_emod_iff_emod_sub_eq_zero, ← Int.dvd_iff_emod_eq_zero]
  exact ⟨fun h => ⟨Int.dvd_trans (Int.dvd_mul_right _ _) h,
    Int.dvd_trans (Int.dvd_mul_left _ _) h⟩,
    fun h => coprime_product_dvd p q (x - y) coprime h.1 h.2⟩

#print axioms crt_representative
#print axioms coprime_product_dvd
#print axioms crt_same_remainder

end CryptoLean
