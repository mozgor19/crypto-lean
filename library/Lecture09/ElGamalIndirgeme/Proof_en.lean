import CryptoLean.Lecture09.ElGamal.Proof
import CryptoLean.Lecture09.GrupCarpimi.Proof
import CryptoLean.Lecture02.AyirtEdilemezlik.Proof

namespace CryptoLean
open GroupLaw

variable {G : Type u} [GroupLaw G]

def elgamalGameGuess (messages : G → G × G) (guess : G → G × G → Bool)
    (publicKey first mask : G) (bit : Bool) : Bool :=
  let pair := messages publicKey
  let message := if bit then pair.2 else pair.1
  guess publicKey (first, message * mask)

theorem elgamal_real_game (g : G) (secret nonce : Nat)
    (messages : G → G × G) (guess : G → G × G → Bool) (bit : Bool) :
    elgamalGameGuess messages guess (power g secret) (power g nonce)
      (power (power g secret) nonce) bit =
    guess (power g secret) (elgamalEncrypt g (power g secret)
      (if bit then (messages (power g secret)).2 else (messages (power g secret)).1)
      nonce) := rfl

theorem elgamal_ideal_half [DecidableEq G] (uniform : List G)
    (nodup : uniform.Nodup) (complete : ∀ g, g ∈ uniform)
    (publicKey first : G) (messages : G → G × G) (guess : G → G × G → Bool) :
    eventCount uniform (fun mask => ¬elgamalGameGuess messages guess publicKey first mask false) +
      eventCount uniform (fun mask => elgamalGameGuess messages guess publicKey first mask true) =
      uniform.length := by
  let m₀ := (messages publicKey).1
  let m₁ := (messages publicKey).2
  let query (value : G) := guess publicKey (first, value)
  have nonempty : uniform ≠ [] := by
    intro h
    simpa [h] using complete 1
  have counts : ∀ y, outcomeCount (uniform.map (m₀ * ·)) y =
      outcomeCount (uniform.map (m₁ * ·)) y := by
    intro y
    rw [group_left_translation_count uniform nodup complete m₀ y,
      group_left_translation_count uniform nodup complete m₁ y]
  have half := (challenge_half_iff_same_distribution (uniform.map (m₀ * ·))
    (uniform.map (m₁ * ·)) (by simp) (by simpa) |>.2 counts) query
  unfold guessCount eventCount at half
  unfold eventCount
  simpa [List.countP_map, Function.comp_def, query, elgamalGameGuess, m₀, m₁] using half

#print axioms elgamal_real_game
#print axioms elgamal_ideal_half

end CryptoLean
