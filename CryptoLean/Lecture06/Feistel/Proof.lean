import CryptoLean.Common.BitStrings

namespace CryptoLean

def feistelRound (f : Bits n → Bits n) (pair : Bits n × Bits n) : Bits n × Bits n :=
  (pair.2, xorBits pair.1 (f pair.2))

def feistelInverse (f : Bits n → Bits n) (pair : Bits n × Bits n) : Bits n × Bits n :=
  (xorBits pair.2 (f pair.1), pair.1)

theorem feistel_left_inverse (f : Bits n → Bits n) (pair : Bits n × Bits n) :
    feistelInverse f (feistelRound f pair) = pair := by
  simp [feistelInverse, feistelRound]

theorem feistel_right_inverse (f : Bits n → Bits n) (pair : Bits n × Bits n) :
    feistelRound f (feistelInverse f pair) = pair := by
  simp [feistelInverse, feistelRound]

#print axioms feistel_left_inverse
#print axioms feistel_right_inverse

end CryptoLean
