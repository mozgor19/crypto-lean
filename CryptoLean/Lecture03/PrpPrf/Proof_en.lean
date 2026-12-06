import CryptoLean.Lecture01.DogumGunu.Proof

namespace CryptoLean

/-- Conditioning a finite experiment on a good event changes every event
probability by at most the probability of the bad event. -/
theorem conditioning_advantage_count (samples : List X) (good observe : X → Bool) :
    let kept := samples.filter good
    let dropped := samples.filter fun x => !good x
    eventCount kept observe * samples.length ≤
      eventCount samples observe * kept.length + dropped.length * kept.length ∧
    eventCount samples observe * kept.length ≤
      eventCount kept observe * samples.length + dropped.length * kept.length := by
  let kept := samples.filter good
  let dropped := samples.filter fun x => !good x
  have splitLength : samples.length = kept.length + dropped.length :=
    (List.filter_append_perm good samples).length_eq.symm.trans List.length_append
  have splitCount : eventCount samples observe =
      eventCount kept observe + eventCount dropped observe :=
    List.countP_eq_countP_filter_add samples observe good
  have keptBound : eventCount kept observe * dropped.length ≤ dropped.length * kept.length := by
    rw [Nat.mul_comm dropped.length kept.length]
    exact Nat.mul_le_mul_right _ (List.countP_le_length)
  have dropBound : eventCount dropped observe * kept.length ≤ dropped.length * kept.length :=
    Nat.mul_le_mul_right _ List.countP_le_length
  change eventCount kept observe * samples.length ≤
      eventCount samples observe * kept.length + dropped.length * kept.length ∧
    eventCount samples observe * kept.length ≤
      eventCount kept observe * samples.length + dropped.length * kept.length
  rw [splitLength, splitCount, Nat.mul_add, Nat.add_mul]
  omega

theorem independent_vs_distinct_draws [DecidableEq A] (alphabet : List A)
    (nodup : alphabet.Nodup) (q : Nat) (observe : List A → Bool) :
    let total := alphabet.length ^ q
    let good := fallingProduct alphabet.length q
    let independent := eventCount (allDraws alphabet q) observe
    let distinct := eventCount (distinctDraws alphabet q) observe
    distinct * total ≤ independent * good + (total - good) * good ∧
      independent * good ≤ distinct * total + (total - good) * good := by
  have h := conditioning_advantage_count (allDraws alphabet q) (fun draw => decide draw.Nodup) observe
  dsimp only at h ⊢
  have bad : (List.filter (fun draw => !decide draw.Nodup) (allDraws alphabet q)).length =
      alphabet.length ^ q - fallingProduct alphabet.length q := by
    rw [← List.countP_eq_length_filter]
    change eventCount (allDraws alphabet q) (fun draw => !decide draw.Nodup) = _
    have same : (fun draw : List A => !decide draw.Nodup) = fun draw => decide (¬draw.Nodup) := by
      funext draw
      by_cases h : draw.Nodup <;> simp [h]
    rw [same, birthday_exact_counts alphabet nodup]
  rw [bad, distinct_draws_filter alphabet nodup, all_draws_length, distinct_draws_length] at h
  exact h

#print axioms conditioning_advantage_count
#print axioms independent_vs_distinct_draws

end CryptoLean
