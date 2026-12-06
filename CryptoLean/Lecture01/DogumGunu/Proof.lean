import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

def allDraws (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n + 1 => alphabet.flatMap fun x => (allDraws alphabet n).map (x :: ·)

def distinctDraws [DecidableEq α] (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n + 1 => alphabet.flatMap fun x => (distinctDraws (alphabet.erase x) n).map (x :: ·)

def fallingProduct (size : Nat) : Nat → Nat
  | 0 => 1
  | n + 1 => size * fallingProduct (size - 1) n

private theorem flatMap_length_constant (xs : List α) (f : α → List β) (n : Nat)
    (length_eq : ∀ x ∈ xs, (f x).length = n) :
    (xs.flatMap f).length = xs.length * n := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := length_eq x (by simp)
    have ht := ih (fun y hy => length_eq y (by simp [hy]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons, h, ht,
      Nat.add_mul, Nat.one_mul]
    exact Nat.add_comm _ _

theorem all_draws_length (alphabet : List α) (n : Nat) :
    (allDraws alphabet n).length = alphabet.length ^ n := by
  induction n with
  | zero => simp [allDraws]
  | succ n ih =>
    rw [allDraws, Nat.pow_succ, Nat.mul_comm (alphabet.length ^ n)]
    apply flatMap_length_constant
    intro x _
    simpa only [List.length_map] using ih

theorem distinct_draws_length [DecidableEq α] (alphabet : List α) (n : Nat) :
    (distinctDraws alphabet n).length = fallingProduct alphabet.length n := by
  induction n generalizing alphabet with
  | zero => rfl
  | succ n ih =>
    rw [distinctDraws, fallingProduct]
    apply flatMap_length_constant
    intro x hx
    rw [List.length_map, ih, List.length_erase_of_mem hx]

private theorem flatMap_agrees_on_members (xs : List α) (f g : α → List β)
    (same : ∀ x ∈ xs, f x = g x) : xs.flatMap f = xs.flatMap g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.flatMap_cons, same x (by simp)]
    rw [ih (fun y hy => same y (by simp [hy]))]

private theorem restrict_draws (alphabet : List α) (n : Nat) (test : α → Bool) :
    (allDraws alphabet n).filter (fun draw => draw.all test) =
      allDraws (alphabet.filter test) n := by
  induction n with
  | zero => simp [allDraws]
  | succ n ih =>
    simp only [allDraws, List.filter_flatMap, List.filter_map, Function.comp_def,
      List.all_cons]
    calc
      _ = alphabet.flatMap (fun y =>
          if test y then (allDraws (alphabet.filter test) n).map (y :: ·) else []) := by
        apply flatMap_agrees_on_members
        intro y _
        cases h : test y <;> simp [h, ih]
      _ = _ := by
        clear ih
        generalize allDraws (alphabet.filter test) n = suffixes
        induction alphabet with
        | nil => rfl
        | cons y ys ihys =>
          cases h : test y <;> simp [h, List.flatMap_cons, ihys]

theorem distinct_draws_filter [DecidableEq α] (alphabet : List α)
    (nodup : alphabet.Nodup) (n : Nat) :
    (allDraws alphabet n).filter (fun draw => decide draw.Nodup) =
      distinctDraws alphabet n := by
  induction n generalizing alphabet with
  | zero => simp [allDraws, distinctDraws]
  | succ n ih =>
    rw [allDraws, distinctDraws, List.filter_flatMap]
    apply flatMap_agrees_on_members
    intro x hx
    have erase_eq : alphabet.filter (· != x) = alphabet.erase x :=
      (nodup.erase_eq_filter x).symm
    have excluded (draw : List α) : (x :: draw).Nodup ↔
        draw.Nodup ∧ ∀ y ∈ draw, y ≠ x := by
      rw [List.nodup_cons]
      constructor
      · intro ⟨notMem, valid⟩
        refine ⟨valid, ?_⟩
        intro y hy he
        exact notMem (he ▸ hy)
      · intro ⟨valid, different⟩
        exact ⟨fun h => different x h rfl, valid⟩
    rw [List.filter_map]
    have pred_eq : (fun draw : List α => decide (x :: draw).Nodup) =
        (fun draw => decide draw.Nodup && draw.all (· != x)) := by
      funext draw
      apply Bool.eq_iff_iff.mpr
      simp only [decide_eq_true_eq, Bool.and_eq_true, List.all_eq_true, bne_iff_ne]
      exact excluded draw
    change ((allDraws alphabet n).filter (fun draw => decide (x :: draw).Nodup)).map (x :: ·) = _
    rw [pred_eq, ← List.filter_filter]
    rw [restrict_draws, erase_eq, ih _ (nodup.erase x)]

theorem birthday_exact_counts [DecidableEq α] (alphabet : List α)
    (nodup : alphabet.Nodup) (n : Nat) :
    eventCount (allDraws alphabet n) (fun draw => decide (¬ draw.Nodup)) =
      alphabet.length ^ n - fallingProduct alphabet.length n := by
  unfold eventCount
  have h := List.length_eq_countP_add_countP
    (fun draw : List α => decide draw.Nodup) (l := allDraws alphabet n)
  simp only [all_draws_length, List.countP_eq_length_filter, distinct_draws_filter alphabet nodup,
    distinct_draws_length, decide_eq_true_eq] at h
  rw [List.countP_eq_length_filter]
  omega

#print axioms all_draws_length
#print axioms distinct_draws_length
#print axioms distinct_draws_filter
#print axioms birthday_exact_counts

#print axioms flatMap_length_constant
#print axioms flatMap_agrees_on_members
#print axioms restrict_draws

end CryptoLean
