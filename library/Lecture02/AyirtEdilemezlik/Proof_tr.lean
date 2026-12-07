import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Başarı olasılığının payı. İki meydan okuma listesi aynı uzunluktaysa payda bu uzunluğun iki katıdır. -/
def guessCount (left right : List C) (guess : C → Bool) : Nat :=
  eventCount left (fun c => ¬guess c) + eventCount right guess

theorem challenge_half_iff_same_distribution [DecidableEq C]
    (left right : List C) (_sameSize : left.length = right.length)
    (_nonempty : left ≠ []) :
    (∀ guess : C → Bool, guessCount left right guess = left.length) ↔
      ∀ c, outcomeCount left c = outcomeCount right c := by
  constructor
  · intro h c
    have h' := h (fun x => x == c)
    have htotal := List.length_eq_countP_add_countP (fun x => x == c) (l := left)
    simp only [guessCount, eventCount] at h'
    simp only [outcomeCount, List.count_eq_countP]
    omega
  · intro h guess
    have he := countP_eq_of_point_counts left right h guess
    have htotal := List.length_eq_countP_add_countP guess (l := left)
    simp only [guessCount, eventCount] at he ⊢
    omega

#print axioms challenge_half_iff_same_distribution

end CryptoLean
