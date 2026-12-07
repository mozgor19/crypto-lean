import Std

namespace CryptoLean

def lamportTag (secret : Fin n → Bool → X) (message : Fin n → Bool) : Fin n → X :=
  fun i => secret i (message i)

def lamportCheck (f : X → Y) (public : Fin n → Bool → Y)
    (message : Fin n → Bool) (tag : Fin n → X) : Prop :=
  ∀ i, f (tag i) = public i (message i)

theorem lamport_correct (f : X → Y) (secret : Fin n → Bool → X) (message : Fin n → Bool) :
    lamportCheck f (fun i b => f (secret i b)) message (lamportTag secret message) :=
  fun _ => rfl

theorem lamport_fresh_bit (f : X → Y) (public : Fin n → Bool → Y)
    (signed forged : Fin n → Bool) (tag : Fin n → X)
    (different : signed ≠ forged) (valid : lamportCheck f public forged tag) :
    ∃ i : Fin n, forged i ≠ signed i ∧ f (tag i) = public i (!signed i) := by
  classical
  have h : ∃ i, forged i ≠ signed i := by
    by_cases hex : ∃ i, forged i ≠ signed i
    · exact hex
    · have he : forged = signed := by
        funext i
        exact Classical.byContradiction (fun hn => hex ⟨i, hn⟩)
      exact False.elim (different he.symm)
  obtain ⟨i, hne⟩ := h
  have flipped : forged i = !signed i := by
    cases hs : signed i <;> cases hf : forged i <;> simp_all
  exact ⟨i, hne, flipped ▸ valid i⟩

#print axioms lamport_correct
#print axioms lamport_fresh_bit

end CryptoLean
