import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

def inversionCheck [DecidableEq Y] (generate : X → Y) (invert : Y → X) (y : Y) : Bool :=
  decide (generate (invert y) = y)

theorem output_test_eq_inversion [DecidableEq Y] (generate : X → Y) (invert : Y → X)
    (seeds : List X) :
    eventCount (seeds.map generate) (inversionCheck generate invert) =
      eventCount seeds (fun x => decide (generate (invert (generate x)) = generate x)) := by
  simp [eventCount, inversionCheck, List.countP_map, Function.comp_def]

theorem uniform_output_test_bound [DecidableEq X] [DecidableEq Y]
    (generate : X → Y) (invert : Y → X)
    (seeds : List X) (outputs : List Y) (complete : ∀ x, x ∈ seeds)
    (nodup : outputs.Nodup) :
    eventCount outputs (inversionCheck generate invert) ≤ seeds.length := by
  let accepted := outputs.filter (inversionCheck generate invert)
  have distinct : accepted.Nodup := nodup.filter _
  have injective (a b : Y) (ha : a ∈ accepted) (hb : b ∈ accepted)
      (same : invert a = invert b) : a = b := by
    have ea : generate (invert a) = a := of_decide_eq_true (List.mem_filter.mp ha).2
    have eb : generate (invert b) = b := of_decide_eq_true (List.mem_filter.mp hb).2
    rw [← ea, ← eb, same]
  have mapped : (accepted.map invert).Nodup := by
    apply List.pairwise_map.mpr
    apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij he
    apply (List.pairwise_iff_getElem.mp distinct) i j hi hj hij
    exact injective _ _ (List.getElem_mem hi) (List.getElem_mem hj) he
  have h := nodup_subset_length mapped (ys := seeds) (fun x _ => complete x)
  simpa only [eventCount, List.countP_eq_length_filter, List.length_map, accepted] using h

#print axioms output_test_eq_inversion
#print axioms uniform_output_test_bound

end CryptoLean
