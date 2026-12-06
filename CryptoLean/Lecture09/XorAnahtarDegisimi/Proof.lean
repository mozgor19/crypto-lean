import CryptoLean.Common.BitStrings

namespace CryptoLean

theorem xor_exchange_agrees (k r t : Bits n) :
    xorBits (xorBits (xorBits (xorBits k r) t) r) t = k := by
  funext i
  unfold xorBits
  cases k i <;> cases r i <;> cases t i <;> rfl

theorem xor_exchange_transcript_recovers (k r t : Bits n) :
    let s := xorBits k r
    let u := xorBits s t
    let w := xorBits u r
    xorBits (xorBits s u) w = k := by
  funext i
  unfold xorBits
  cases k i <;> cases r i <;> cases t i <;> rfl

#print axioms xor_exchange_agrees
#print axioms xor_exchange_transcript_recovers

end CryptoLean
