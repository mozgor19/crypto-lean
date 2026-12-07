import CryptoLean.Common.BitStrings

namespace CryptoLean

theorem otp_reuse_xor (m₀ m₁ k : Bits n) :
    xorBits (xorBits m₀ k) (xorBits m₁ k) = xorBits m₀ m₁ :=
  xorBits_same_mask m₀ m₁ k

#print axioms otp_reuse_xor

end CryptoLean
