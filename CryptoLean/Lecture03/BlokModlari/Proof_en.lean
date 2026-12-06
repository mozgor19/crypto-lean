import CryptoLean.Common.BitStrings

namespace CryptoLean

def cbcEncrypt (enc : Bits n → Bits n) (previous : Bits n) : List (Bits n) → List (Bits n)
  | [] => []
  | m :: rest =>
    let c := enc (xorBits m previous)
    c :: cbcEncrypt enc c rest

def cbcDecrypt (dec : Bits n → Bits n) (previous : Bits n) : List (Bits n) → List (Bits n)
  | [] => []
  | c :: rest =>
    xorBits (dec c) previous :: cbcDecrypt dec c rest

theorem cbc_correct (enc dec : Bits n → Bits n) (inverse : ∀ x, dec (enc x) = x)
    (initial : Bits n) (message : List (Bits n)) :
    cbcDecrypt dec initial (cbcEncrypt enc initial message) = message := by
  induction message generalizing initial with
  | nil => rfl
  | cons m rest ih =>
    simp only [cbcEncrypt, cbcDecrypt, inverse, xorBits_cancel_right, ih]

def counterMask (block : Nat → Bits n) (counter : Nat) : List (Bits n) → List (Bits n)
  | [] => []
  | m :: rest => xorBits m (block counter) :: counterMask block (counter + 1) rest

theorem ctr_correct (block : Nat → Bits n) (counter : Nat) (message : List (Bits n)) :
    counterMask block counter (counterMask block counter message) = message := by
  induction message generalizing counter with
  | nil => rfl
  | cons m rest ih =>
    simp only [counterMask, xorBits_cancel_right, ih]

theorem ecb_block_patterns (enc dec : Bits n → Bits n) (inverse : ∀ x, dec (enc x) = x)
    (a b : Bits n) :
    enc a = enc b ↔ a = b :=
  ⟨fun h => by simpa only [inverse] using congrArg dec h, congrArg enc⟩

#print axioms cbc_correct
#print axioms ctr_correct
#print axioms ecb_block_patterns

end CryptoLean
