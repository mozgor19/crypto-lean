import Std

namespace CryptoLean

/-- A finite discrete experiment uses uniformly sampled positions of a list.
Repeated entries give an outcome the corresponding integer weight. -/
def eventCount (outcomes : List α) (event : α → Bool) : Nat :=
  outcomes.countP event

def outcomeCount [DecidableEq α] (outcomes : List α) (outcome : α) : Nat :=
  outcomes.count outcome

theorem count_union_le (outcomes : List α) (p q : α → Bool) :
    eventCount outcomes (fun x => p x || q x) ≤
      eventCount outcomes p + eventCount outcomes q := by
  unfold eventCount
  induction outcomes with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [List.countP_cons, hp, hq] at * <;> omega

theorem countP_eq_of_point_counts [DecidableEq α] (xs ys : List α)
    (h : ∀ x, outcomeCount xs x = outcomeCount ys x) (p : α → Bool) :
    eventCount xs p = eventCount ys p :=
  List.Perm.countP_eq p (List.perm_iff_count.mpr h)

theorem nodup_map_of_injective {xs : List α} (h : xs.Nodup) (f : α → β)
    (hf : ∀ a b, f a = f b → a = b) : (xs.map f).Nodup :=
  List.pairwise_map.mpr (h.imp fun hn he => hn (hf _ _ he))

theorem nodup_subset_length [DecidableEq α] {xs ys : List α}
    (hx : xs.Nodup) (subset : ∀ x ∈ xs, x ∈ ys) : xs.length ≤ ys.length := by
  induction xs generalizing ys with
  | nil => simp
  | cons x xs ih =>
    have hxs := List.nodup_cons.mp hx
    have hmem : x ∈ ys := subset x (by simp)
    have htail : ∀ y ∈ xs, y ∈ ys.erase x := by
      intro y hy
      have hne : y ≠ x := fun h => hxs.1 (h ▸ hy)
      exact (List.mem_erase_of_ne hne).2 (subset y (by simp [hy]))
    have hle := ih hxs.2 (ys := ys.erase x) htail
    have hlen := List.length_erase_of_mem hmem
    have hpos := List.length_pos_of_mem hmem
    simp only [List.length_cons]
    omega

theorem count_eq_one_of_nodup [DecidableEq α] {xs : List α} {x : α}
    (h : xs.Nodup) (hx : x ∈ xs) : outcomeCount xs x = 1 := by
  unfold outcomeCount
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    rcases List.mem_cons.mp hx with rfl | hx
    · simp [List.count_cons, List.count_eq_zero_of_not_mem (List.nodup_cons.mp h).1]
    · have ha : a ≠ x := fun he => (List.nodup_cons.mp h).1 (he ▸ hx)
      simp [List.count_cons, ha, ih (List.nodup_cons.mp h).2 hx]

theorem complete_of_nodup_subset_same_length [DecidableEq α] {xs ys : List α}
    (hx : xs.Nodup) (subset : ∀ x ∈ xs, x ∈ ys)
    (sameLength : xs.length = ys.length) :
    ∀ y ∈ ys, y ∈ xs := by
  intro y hy
  apply Decidable.byContradiction
  intro missing
  have hne : ∀ x ∈ xs, x ≠ y := by
    intro x hx he
    exact missing (he ▸ hx)
  have shorter := nodup_subset_length hx
    (ys := ys.erase y) (fun x hx => (List.mem_erase_of_ne (hne x hx)).2 (subset x hx))
  have hlen := List.length_erase_of_mem hy
  have hpos := List.length_pos_of_mem hy
  omega

theorem count_map_eq_count_preimage [DecidableEq α] [DecidableEq β]
    (xs : List α) (f : α → β) (x : α) (y : β)
    (fiber : ∀ a, f a = y ↔ a = x) :
    outcomeCount (xs.map f) y = outcomeCount xs x := by
  unfold outcomeCount
  simp only [List.count_eq_countP, List.countP_map]
  apply List.countP_congr
  intro a _
  simpa only [Function.comp_apply, beq_iff_eq] using fiber a

#print axioms count_union_le
#print axioms countP_eq_of_point_counts
#print axioms nodup_map_of_injective
#print axioms nodup_subset_length
#print axioms count_eq_one_of_nodup
#print axioms complete_of_nodup_subset_same_length
#print axioms count_map_eq_count_preimage

end CryptoLean
