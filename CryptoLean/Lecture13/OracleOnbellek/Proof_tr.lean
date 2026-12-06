import Std

namespace CryptoLean

def memoQuery [DecidableEq K] (table : K → V) (cache : List (K × V)) (query : K) :
    V × List (K × V) :=
  match cache.lookup query with
  | some value => (value, cache)
  | none => (table query, (query, table query) :: cache)

theorem memo_query_correct [DecidableEq K] (table : K → V) (cache : List (K × V))
    (consistent : ∀ k v, cache.lookup k = some v → v = table k) (query : K) :
    (memoQuery table cache query).1 = table query ∧
      ∀ k v, (memoQuery table cache query).2.lookup k = some v → v = table k := by
  unfold memoQuery
  split
  · rename_i value h
    exact ⟨consistent query value h, consistent⟩
  · constructor
    · rfl
    · intro k v h
      by_cases he : query = k
      · subst k
        simpa using h.symm
      · apply consistent k v
        have hbeq : (k == query) = false := Bool.eq_false_iff.2 (fun hh => he (eq_of_beq hh).symm)
        simpa [List.lookup, hbeq] using h

inductive QueryProgram (K V : Type) where
  | done
  | ask (key : K) (next : V → QueryProgram K V)

def runOracle (table : K → V) : QueryProgram K V → List (K × V)
  | .done => []
  | .ask k next => (k, table k) :: runOracle table (next (table k))

def runMemoOracle [DecidableEq K] (table : K → V) (cache : List (K × V)) :
    QueryProgram K V → List (K × V)
  | .done => []
  | .ask k next =>
    let step := memoQuery table cache k
    (k, step.1) :: runMemoOracle table step.2 (next step.1)

theorem memo_oracle_transcript [DecidableEq K] (table : K → V) (program : QueryProgram K V)
    (cache : List (K × V))
    (consistent : ∀ k v, cache.lookup k = some v → v = table k) :
    runMemoOracle table cache program = runOracle table program := by
  induction program generalizing cache with
  | done => rfl
  | ask k next ih =>
    obtain ⟨value, valid⟩ := memo_query_correct table cache consistent k
    simp only [runMemoOracle, runOracle, value, ih (table k) _ valid]

#print axioms memo_query_correct
#print axioms memo_oracle_transcript

end CryptoLean
