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

def pairCount : Nat → Nat
  | 0 => 0
  | q + 1 => pairCount q + q

theorem falling_product_succ_right (size q : Nat) :
    fallingProduct size (q + 1) = fallingProduct size q * (size - q) := by
  induction q generalizing size with
  | zero => simp [fallingProduct]
  | succ q ih =>
    cases size with
    | zero => simp [fallingProduct]
    | succ size =>
      change (size + 1) * fallingProduct (size + 1 - 1) (q + 1) =
        ((size + 1) * fallingProduct (size + 1 - 1) q) * (size + 1 - (q + 1))
      simp only [Nat.add_sub_cancel, Nat.succ_sub_succ_eq_sub, Nat.sub_zero]
      rw [ih size, Nat.mul_assoc]

theorem falling_product_le_power (size q : Nat) :
    fallingProduct size q ≤ size ^ q := by
  induction q with
  | zero => exact Nat.le_refl _
  | succ q ih =>
    rw [falling_product_succ_right, Nat.pow_succ]
    exact Nat.mul_le_mul ih (Nat.sub_le _ _)

theorem birthday_union_bound (size q : Nat) :
    size * (size ^ q - fallingProduct size q) ≤ pairCount q * size ^ q := by
  induction q with
  | zero => simp [fallingProduct, pairCount]
  | succ q ih =>
    rw [Nat.pow_succ, falling_product_succ_right, pairCount]
    let total := size ^ q
    let good := fallingProduct size q
    change size * (total * size - good * (size - q)) ≤ (pairCount q + q) * (total * size)
    have good_le : good ≤ total := falling_product_le_power size q
    by_cases h : q ≤ size
    · have hg : good * (size - q) + good * q = good * size := by
        rw [← Nat.mul_add, Nat.sub_add_cancel h]
      have ht : (total - good) * size + good * size = total * size := by
        rw [← Nat.add_mul, Nat.sub_add_cancel good_le]
      have diff : total * size - good * (size - q) = (total - good) * size + good * q := by
        omega
      rw [diff, Nat.mul_add, Nat.add_mul, ← Nat.mul_assoc]
      have b₁ : size * (total - good) * size ≤ pairCount q * (total * size) := by
        rw [← Nat.mul_assoc]
        exact Nat.mul_le_mul_right size ih
      have b₂ : size * (good * q) ≤ q * (total * size) := by
        calc
          _ = q * (good * size) := by ac_rfl
          _ ≤ _ := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ good_le)
      omega
    · exact Nat.le_trans (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
        (Nat.mul_le_mul_right _ (by omega))

#print axioms all_draws_length
#print axioms distinct_draws_length
#print axioms distinct_draws_filter
#print axioms birthday_exact_counts
#print axioms falling_product_succ_right
#print axioms falling_product_le_power
#print axioms birthday_union_bound

#print axioms flatMap_length_constant
#print axioms flatMap_agrees_on_members
#print axioms restrict_draws

end CryptoLean
