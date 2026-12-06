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

#print axioms crt_representative

end CryptoLean
