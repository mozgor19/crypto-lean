import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

def expectationNumerator (xs : List α) (f : α → Nat) : Nat :=
  (xs.map f).sum

theorem expectation_add (xs : List α) (f g : α → Nat) :
    expectationNumerator xs (fun x => f x + g x) =
      expectationNumerator xs f + expectationNumerator xs g := by
  unfold expectationNumerator
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    omega

theorem markov_numerator (xs : List α) (f : α → Nat) (v : Nat) :
    v * eventCount xs (fun x => decide (v ≤ f x)) ≤ expectationNumerator xs f := by
  unfold expectationNumerator eventCount
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases h : v ≤ f x
    · simp only [List.countP_cons, h, decide_true, if_true, List.map_cons,
        List.sum_cons, Nat.mul_add, Nat.mul_one]
      omega
    · simp only [List.countP_cons, h, decide_false, Bool.false_eq_true, if_false,
        Nat.add_zero, List.map_cons, List.sum_cons]
      omega

theorem squared_deviation_bound (xs : List α) (f : α → Int)
    (center : Int) (radius : Nat) :
    radius ^ 2 * eventCount xs (fun x => decide (radius ≤ (f x - center).natAbs)) ≤
      expectationNumerator xs (fun x => (f x - center).natAbs ^ 2) := by
  refine Nat.le_trans (Nat.mul_le_mul_left _ (List.countP_mono_left ?_))
    (markov_numerator xs _ (radius ^ 2))
  intro x _ hx
  exact decide_eq_true (Nat.pow_le_pow_left (of_decide_eq_true hx) _)

#print axioms expectation_add
#print axioms markov_numerator
#print axioms squared_deviation_bound

end CryptoLean
