import CryptoLean.Lecture07.GrupKurallari.Proof
import CryptoLean.Common.FiniteExperiment

namespace CryptoLean
open GroupLaw

variable {G : Type u} [GroupLaw G]

def multiplyAll (xs : List G) : G :=
  xs.foldr (· * ·) 1

theorem multiply_all_translated (g : G) (xs : List G) (comm : ∀ a b : G, a * b = b * a) :
    multiplyAll (xs.map (g * ·)) = power g xs.length * multiplyAll xs := by
  induction xs with
  | nil =>
    change 1 = (1 : G) * 1
    exact (one_mul 1).symm
  | cons x xs ih =>
    change (g * x) * multiplyAll (xs.map (g * ·)) =
      (power g xs.length * g) * (x * multiplyAll xs)
    rw [ih]
    calc
      (g * x) * (power g xs.length * multiplyAll xs) =
          g * (x * power g xs.length) * multiplyAll xs := by simp only [assoc]
      _ = (power g xs.length * g) * (x * multiplyAll xs) := by
        rw [comm x (power g xs.length)]
        simp only [assoc]
        rw [← assoc g (power g xs.length), comm g (power g xs.length), assoc]

theorem finite_abelian_order_power [DecidableEq G] (elements : List G)
    (nodup : elements.Nodup) (complete : ∀ g, g ∈ elements)
    (comm : ∀ a b : G, a * b = b * a) (g : G) :
    power g elements.length = 1 := by
  have perm : (elements.map (g * ·)).Perm elements := by
    apply List.perm_iff_count.mpr
    intro c
    change outcomeCount (elements.map (g * ·)) c = outcomeCount elements c
    rw [count_map_eq_count_preimage elements (g * ·) (inv g * c) c]
    · rw [count_eq_one_of_nodup nodup (complete _), count_eq_one_of_nodup nodup (complete _)]
    · intro x
      constructor
      · intro h
        have he := congrArg (inv g * ·) h
        simpa only [← assoc, inv_mul, one_mul] using he
      · rintro rfl
        rw [← assoc, mul_inv, one_mul]
  have hprod : multiplyAll (elements.map (g * ·)) = multiplyAll elements := by
    unfold multiplyAll
    apply List.Perm.foldr_eq' perm
    intro a _ b _ acc
    change b * (a * acc) = a * (b * acc)
    rw [← assoc, ← assoc, comm a b]
  apply group_cancel_right _ _ (multiplyAll elements)
  rw [← multiply_all_translated g elements comm, hprod, one_mul]

#print axioms multiply_all_translated
#print axioms finite_abelian_order_power

end CryptoLean
