import CryptoLean.Lecture01.Kaydirma.Proof

namespace CryptoLean

def vigenereEncrypt (size : Int) (period : Nat) (key : Nat → Int)
    (message : Nat → Int) : Nat → Int :=
  fun i => shiftEncrypt size (key (i % period)) (message i)

def vigenereDecrypt (size : Int) (period : Nat) (key : Nat → Int)
    (ciphertext : Nat → Int) : Nat → Int :=
  fun i => shiftDecrypt size (key (i % period)) (ciphertext i)

theorem vigenere_correct (size : Int) (period : Nat) (key message : Nat → Int)
    (alphabet : ∀ i, 0 ≤ message i ∧ message i < size) :
    vigenereDecrypt size period key (vigenereEncrypt size period key message) = message := by
  funext i
  exact shift_correct_on_alphabet (key (i % period)) (alphabet i).1 (alphabet i).2

#print axioms vigenere_correct

end CryptoLean
