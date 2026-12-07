import Std

namespace CryptoLean

def shiftEncrypt (size key message : Int) : Int := (message + key) % size

def shiftDecrypt (size key ciphertext : Int) : Int := (ciphertext - key) % size

theorem shift_correct (size key message : Int) :
    shiftDecrypt size key (shiftEncrypt size key message) = message % size := by
  unfold shiftDecrypt shiftEncrypt
  rw [Int.sub_emod, Int.emod_emod, ← Int.sub_emod, Int.add_sub_cancel]

theorem shift_correct_on_alphabet {size message : Int} (key : Int)
    (hLower : 0 ≤ message) (hUpper : message < size) :
    shiftDecrypt size key (shiftEncrypt size key message) = message := by
  rw [shift_correct, Int.emod_eq_of_lt hLower hUpper]

#print axioms shift_correct
#print axioms shift_correct_on_alphabet

end CryptoLean
