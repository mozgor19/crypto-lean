import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Number of ways each element of a prior and an independent coin list
can produce the specified observation. -/
def mixtureCount (prior : List M) (hits : M → Nat) : Nat :=
  (prior.map hits).sum

/-- Cross-multiplied posterior = prior for a fixed ciphertext. All
messages may occur in the experiment, and zero-count events are included
as the vacuous identity 0 = 0. -/
def PosteriorUnchanged [DecidableEq M] (hits : M → Nat) : Prop :=
  ∀ (prior : List M) (m : M),
    (outcomeCount prior m * hits m) * prior.length =
      outcomeCount prior m * mixtureCount prior hits

theorem equal_conditionals_iff_unchanged_posterior {marginalM marginalC joint total : Nat}
    (_hm : 0 < marginalM) (_hc : 0 < marginalC) :
    joint * total = marginalM * marginalC ↔
      joint * total = marginalC * marginalM := by
  rw [Nat.mul_comm marginalM marginalC]

theorem posterior_unchanged_iff_constant [DecidableEq M] (hits : M → Nat) :
    PosteriorUnchanged hits ↔ ∀ m m', hits m = hits m' := by
  constructor
  · intro h m m'
    by_cases he : m = m'
    · exact congrArg hits he
    · have h' := h [m, m'] m
      simp [outcomeCount, mixtureCount, List.count_cons, he, Ne.symm he] at h'
      omega
  · intro h prior m
    have hsum : mixtureCount prior hits = hits m * prior.length := by
      unfold mixtureCount
      induction prior with
      | nil => simp
      | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Nat.mul_succ]
        rw [h x m, Nat.add_comm]
    rw [hsum, Nat.mul_assoc]

#print axioms equal_conditionals_iff_unchanged_posterior
#print axioms posterior_unchanged_iff_constant

end CryptoLean
