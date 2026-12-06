import CryptoLean.Common.BitStrings
import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

def prependBit (b : Bool) (tail : Bits n) : Bits (n + 1) :=
  Fin.cases b tail

def allBits : (n : Nat) → List (Bits n)
  | 0 => [fun i => Fin.elim0 i]
  | n + 1 => (allBits n).map (prependBit false) ++ (allBits n).map (prependBit true)

theorem prepend_bit_injective (b : Bool) (x y : Bits n)
    (same : prependBit b x = prependBit b y) : x = y := by
  funext i
  have h := congrFun same i.succ
  simpa [prependBit] using h

theorem all_bits_complete (n : Nat) (x : Bits n) : x ∈ allBits n := by
  induction n with
  | zero =>
    have h : x = fun i => Fin.elim0 i := by
      funext i
      exact Fin.elim0 i
    simp [allBits, h]
  | succ n ih =>
    let tail : Bits n := fun i => x i.succ
    have reconstruct : prependBit (x 0) tail = x := by
      funext i
      cases i using Fin.cases with
      | zero => simp [prependBit]
      | succ j => simp [prependBit, tail]
    have hit : x ∈ (allBits n).map (prependBit (x 0)) :=
      List.mem_map.mpr ⟨tail, ih tail, reconstruct⟩
    cases h : x 0 with
    | false => exact List.mem_append_left _ (h ▸ hit)
    | true => exact List.mem_append_right _ (h ▸ hit)

theorem all_bits_nodup (n : Nat) : (allBits n).Nodup := by
  induction n with
  | zero => simp [allBits]
  | succ n ih =>
    unfold allBits
    refine List.pairwise_append.mpr ⟨
      nodup_map_of_injective ih _ (prepend_bit_injective false),
      nodup_map_of_injective ih _ (prepend_bit_injective true), ?_⟩
    intro x hx y hy he
    obtain ⟨a, _, rfl⟩ := List.mem_map.mp hx
    obtain ⟨b, _, rfl⟩ := List.mem_map.mp hy
    have bit := congrFun he 0
    simp [prependBit] at bit

theorem all_bits_length (n : Nat) : (allBits n).length = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [allBits, List.length_append, List.length_map, ih, Nat.pow_succ, Nat.mul_two]

#print axioms prepend_bit_injective
#print axioms all_bits_complete
#print axioms all_bits_nodup
#print axioms all_bits_length

end CryptoLean
