import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Öncül listedeki her öğenin ve bağımsız para listesinin belirtilen gözlemi kaç yolla üretebildiğini sayar. -/
def mixtureCount (prior : List M) (hits : M → Nat) : Nat :=
  (prior.map hits).sum

/-- Sabit şifreli metin için çapraz çarpımla ardıl ve öncül eşitliği. Sıfır sayımlı olaylar için özdeşlik 0 = 0 olur. -/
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
