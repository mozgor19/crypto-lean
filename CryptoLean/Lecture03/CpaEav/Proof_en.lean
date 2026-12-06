import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Encryption-oracle adversaries consist of a choice and a decision phase.
The decision phase starts after the challenger has selected a message. -/
structure CpaAdversary (M C : Type) where
  choose : (Nat → M → C) → M × M
  guess : (Nat → M → C) → C → Bool

def chosenMessage (pair : M × M) (bit : Bool) : M :=
  if bit then pair.2 else pair.1

def cpaGuess (adversary : CpaAdversary M C) (oracle : Nat → M → C) (challengeEnc : M → C) (bit : Bool) : Bool :=
  adversary.guess oracle (challengeEnc (chosenMessage (adversary.choose oracle) bit))

def eavAsCpa (pair : M × M) (guess : C → Bool) : CpaAdversary M C :=
  ⟨fun _ => pair, fun _ => guess⟩

theorem eav_embedding_count (trials : List ((Nat → M → C) × (M → C) × Bool))
    (pair : M × M) (guess : C → Bool) :
    eventCount trials (fun t => cpaGuess (eavAsCpa pair guess) t.1 t.2.1 t.2.2 == t.2.2) =
    eventCount trials (fun t => guess (t.2.1 (chosenMessage pair t.2.2)) == t.2.2) :=
  rfl

#print axioms eav_embedding_count

end CryptoLean
