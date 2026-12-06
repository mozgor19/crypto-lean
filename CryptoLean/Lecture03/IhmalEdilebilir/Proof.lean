import Std

namespace CryptoLean

/-- For rational-valued functions represented by numerator and denominator,
the reciprocal-power test is stated by cross-multiplication. -/
def Negligible (num denom : Nat → Nat) : Prop :=
  ∀ p : Nat, ∃ threshold : Nat, ∀ n ≥ threshold, num n * n ^ p ≤ denom n

theorem negligible_add {a b denom : Nat → Nat}
    (ha : Negligible a denom) (hb : Negligible b denom) :
    Negligible (fun n => a n + b n) denom := by
  intro p
  obtain ⟨ta, hta⟩ := ha (p + 1)
  obtain ⟨tb, htb⟩ := hb (p + 1)
  refine ⟨max 2 (max ta tb), ?_⟩
  intro n hn
  have ha' := hta n (by omega)
  have hb' := htb n (by omega)
  have two_le : 2 ≤ n := by omega
  rw [Nat.pow_succ, ← Nat.mul_assoc] at ha' hb'
  have bound : (a n * n ^ p) * 2 ≤ denom n :=
    Nat.le_trans (Nat.mul_le_mul_left _ two_le) ha'
  have bound' : (b n * n ^ p) * 2 ≤ denom n :=
    Nat.le_trans (Nat.mul_le_mul_left _ two_le) hb'
  rw [Nat.add_mul]
  omega

theorem negligible_mul_poly_bounded {a denom poly : Nat → Nat} (h : Negligible a denom)
    (p : Nat) (eventually : ∃ t, ∀ n ≥ t, poly n ≤ n ^ p) :
    Negligible (fun n => a n * poly n) denom := by
  intro q
  obtain ⟨ta, hta⟩ := h (p + q)
  obtain ⟨tp, htp⟩ := eventually
  refine ⟨max ta tp, ?_⟩
  intro n hn
  calc
    a n * poly n * n ^ q ≤ a n * n ^ p * n ^ q :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (htp n (by omega)))
    _ = a n * n ^ (p + q) := by rw [Nat.pow_add, Nat.mul_assoc]
    _ ≤ denom n := hta n (by omega)

#print axioms negligible_add
#print axioms negligible_mul_poly_bounded

end CryptoLean
