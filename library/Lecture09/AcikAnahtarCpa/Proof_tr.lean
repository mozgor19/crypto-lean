import CryptoLean.Lecture03.CpaEav.Proof

namespace CryptoLean

def simulatePublicOracle (adversary : CpaAdversary M C)
    (encrypt : P → R → M → C) (pk : P) (oracleCoins : Nat → R) :
    (M × M) × (C → Bool) :=
  let oracle (index : Nat) := encrypt pk (oracleCoins index)
  (adversary.choose oracle, adversary.guess oracle)

theorem public_oracle_simulation (adversary : CpaAdversary M C)
    (encrypt : P → R → M → C) (pk : P) (oracleCoins : Nat → R) (challengeCoins : R) (bit : Bool) :
    let sim := simulatePublicOracle adversary encrypt pk oracleCoins
    sim.2 (encrypt pk challengeCoins (chosenMessage sim.1 bit)) =
      cpaGuess adversary (fun index => encrypt pk (oracleCoins index)) (encrypt pk challengeCoins) bit :=
  rfl

#print axioms public_oracle_simulation

end CryptoLean
