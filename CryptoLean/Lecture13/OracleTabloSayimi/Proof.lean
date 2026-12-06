import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Each listed oracle input independently receives one value. Under
duplicate-free keys and values this enumerates tables without repetition. -/
def oracleTables (keys : List K) (values : List V) : List (List (K × V)) :=
  match keys with
  | [] => [[]]
  | key :: tail =>
    values.flatMap (fun value => (oracleTables tail values).map ((key, value) :: ·))

/-- A partial table requires one specified answer at each assigned input. -/
def fitsOracle [DecidableEq V] (partialTable : K → Option V) (entry : K × V) : Bool :=
  match partialTable entry.1 with
  | none => true
  | some expected => entry.2 == expected

private theorem sum_constant (xs : List X) (f : X → Nat) (value : Nat)
    (same : ∀ x ∈ xs, f x = value) : (xs.map f).sum = xs.length * value := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have h := same x (by simp)
    have ht := ih (fun y hy => same y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, h, ht,
      Nat.add_mul, Nat.one_mul]
    exact Nat.add_comm _ _

private theorem sum_weighted_event (xs : List X) (event : X → Bool) (weight : Nat) :
    (xs.map (fun x => if event x then weight else 0)).sum =
      eventCount xs event * weight := by
  induction xs with
  | nil => simp [eventCount]
  | cons x xs ih =>
    unfold eventCount at ih ⊢
    cases h : event x <;>
      simp [h, List.countP_cons, ih, Nat.add_mul, Nat.add_comm]

theorem oracle_table_count (keys : List K) (values : List V) :
    (oracleTables keys values).length = values.length ^ keys.length := by
  induction keys with
  | nil => rfl
  | cons key tail ih =>
    simp only [oracleTables, List.length_flatMap, List.length_map, List.length_cons,
      Nat.pow_succ]
    rw [sum_constant values _ (oracleTables tail values).length (fun _ _ => rfl), ih]
    exact Nat.mul_comm _ _

theorem oracle_completion_count [DecidableEq V] (keys : List K) (values : List V)
    (nodup : values.Nodup) (complete : ∀ v, v ∈ values)
    (partialTable : K → Option V) :
    eventCount (oracleTables keys values) (fun table => table.all (fitsOracle partialTable)) =
      values.length ^ eventCount keys (fun k => (partialTable k).isNone) := by
  induction keys with
  | nil => simp [oracleTables, eventCount]
  | cons key tail ih =>
    let weight := eventCount (oracleTables tail values) (fun table => table.all (fitsOracle partialTable))
    have splitCount : eventCount (oracleTables (key :: tail) values)
        (fun table => table.all (fitsOracle partialTable)) =
        eventCount values (fun v => fitsOracle partialTable (key, v)) * weight := by
      unfold eventCount oracleTables
      simp only [List.countP_flatMap, List.countP_map, Function.comp_def, List.all_cons]
      change (values.map (fun v => (oracleTables tail values).countP
        (fun table => fitsOracle partialTable (key, v) && table.all (fitsOracle partialTable)))).sum = _
      have same : (fun v => (oracleTables tail values).countP
          (fun table => fitsOracle partialTable (key, v) && table.all (fitsOracle partialTable))) =
          fun v => if fitsOracle partialTable (key, v) then weight else 0 := by
        funext v
        cases h : fitsOracle partialTable (key, v) <;> simp [h, weight, eventCount]
      rw [same, sum_weighted_event]
      rfl
    rw [splitCount, show weight = values.length ^ eventCount tail
      (fun k => (partialTable k).isNone) from ih]
    have pref : eventCount (key :: tail) (fun k => (partialTable k).isNone) =
        eventCount tail (fun k => (partialTable k).isNone) + if (partialTable key).isNone then 1 else 0 :=
      List.countP_cons
    rw [pref]
    cases hp : partialTable key with
    | none =>
      have hwhole : eventCount values (fun v => fitsOracle partialTable (key, v)) = values.length := by
        simp [eventCount, fitsOracle, hp]
      simp [hp, hwhole, Nat.pow_succ, Nat.mul_comm]
    | some expected =>
      have hone : eventCount values (fun v => fitsOracle partialTable (key, v)) = 1 := by
        simpa [fitsOracle, hp, eventCount, outcomeCount, List.count_eq_countP] using
          count_eq_one_of_nodup nodup (complete expected)
      simp [hp, hone]

#print axioms sum_constant
#print axioms sum_weighted_event
#print axioms oracle_table_count
#print axioms oracle_completion_count

end CryptoLean
