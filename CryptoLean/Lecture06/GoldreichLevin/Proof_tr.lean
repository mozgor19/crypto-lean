import CryptoLean.Common.BitStrings
import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

def binaryInner (indices : List (Fin n)) (x r : Bits n) : Bool :=
  eventCount indices (fun i => x i && r i) % 2 == 1

def unitMask (i : Fin n) : Bits n :=
  fun j => j == i

theorem inner_unit_mask (indices : List (Fin n)) (nodup : indices.Nodup)
    (complete : ∀ i, i ∈ indices) (x : Bits n) (i : Fin n) :
    binaryInner indices x (unitMask i) = x i := by
  unfold binaryInner
  have events : eventCount indices (fun j => x j && unitMask i j) =
      eventCount indices (fun j => x i && (j == i)) := by
    apply List.countP_congr
    intro j _
    by_cases h : j = i
    · subst j
      simp [unitMask]
    · simp [unitMask, h]
  rw [events]
  cases hx : x i
  · simp [eventCount, hx]
  · change (eventCount indices (fun j => j == i) % 2 == 1) = true
    have hcount := count_eq_one_of_nodup nodup (complete i)
    change List.count i indices = 1 at hcount
    rw [List.count_eq_countP] at hcount
    unfold eventCount
    rw [hcount]
    decide

theorem perfect_inner_predictor_inverts (indices : List (Fin n)) (nodup : indices.Nodup)
    (complete : ∀ i, i ∈ indices) (f : Bits n → Y) (predict : Y → Bits n → Bool)
    (exactPrediction : ∀ x r, predict (f x) r = binaryInner indices x r) :
    ∃ inverse : Y → Bits n, ∀ x, inverse (f x) = x := by
  refine ⟨fun y i => predict y (unitMask i), ?_⟩
  intro x
  funext i
  change predict (f x) (unitMask i) = x i
  rw [exactPrediction, inner_unit_mask indices nodup complete]

#print axioms inner_unit_mask
#print axioms perfect_inner_predictor_inverts

end CryptoLean
