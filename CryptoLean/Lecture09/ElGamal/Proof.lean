import CryptoLean.Lecture09.DiffieHellman.Proof

namespace CryptoLean
open GroupLaw

variable {G : Type u} [GroupLaw G]

def elgamalEncrypt (g publicKey message : G) (nonce : Nat) : G × G :=
  (power g nonce, message * power publicKey nonce)

def elgamalDecrypt (secret : Nat) (ciphertext : G × G) : G :=
  ciphertext.2 * inv (power ciphertext.1 secret)

theorem elgamal_correct (g message : G) (secret nonce : Nat) :
    elgamalDecrypt secret (elgamalEncrypt g (power g secret) message nonce) = message := by
  unfold elgamalDecrypt elgamalEncrypt
  change message * power (power g secret) nonce * inv (power (power g nonce) secret) = message
  rw [diffie_hellman_agreement g secret nonce, assoc, mul_inv, mul_one]

#print axioms elgamal_correct

end CryptoLean
