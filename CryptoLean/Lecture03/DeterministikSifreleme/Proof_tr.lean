import Std

namespace CryptoLean

theorem enc_injective_of_correct {K M C : Type} (enc : K → M → C) (dec : K → C → M)
    (correct : ∀ k m, dec k (enc k m) = m) (k : K) (m₀ m₁ : M) :
    enc k m₀ = enc k m₁ ↔ m₀ = m₁ := by
  constructor
  · intro h
    simpa only [correct] using congrArg (dec k) h
  · exact congrArg (enc k)

theorem deterministic_multiple_eav {K M C : Type} [DecidableEq C]
    (enc : K → M → C) (dec : K → C → M) (correct : ∀ k m, dec k (enc k m) = m)
    (k : K) (m₀ m₁ : M) (distinct : m₀ ≠ m₁) :
    let distinguish (pair : C × C) := decide (pair.1 ≠ pair.2)
    distinguish (enc k m₀, enc k m₀) = false ∧
      distinguish (enc k m₀, enc k m₁) = true := by
  simp only [decide_eq_false_iff_not, decide_eq_true_iff]
  exact ⟨fun h => h rfl, fun h => distinct ((enc_injective_of_correct enc dec correct k m₀ m₁).1 h)⟩

theorem deterministic_cpa_guess {K M C : Type} [DecidableEq C]
    (enc : K → M → C) (dec : K → C → M) (correct : ∀ k m, dec k (enc k m) = m)
    (k : K) (m₀ m₁ : M) (distinct : m₀ ≠ m₁) (b : Bool) :
    decide (enc k m₀ ≠ enc k (if b then m₁ else m₀)) = b := by
  cases b with
  | false => simp
  | true =>
    apply decide_eq_true
    exact fun h => distinct ((enc_injective_of_correct enc dec correct k m₀ m₁).1 h)

#print axioms enc_injective_of_correct
#print axioms deterministic_multiple_eav
#print axioms deterministic_cpa_guess

end CryptoLean
