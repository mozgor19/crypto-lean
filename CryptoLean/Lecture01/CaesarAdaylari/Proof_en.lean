import CryptoLean.Lecture01.Kaydirma.Proof

namespace CryptoLean

def shiftCandidates (ciphertext : Int) : List Int :=
  (List.range 26).map fun (key : Nat) => shiftDecrypt 26 (key : Int) ciphertext

theorem caesar_known_shift (m : Int) (lower : 0 ≤ m) (upper : m < 26) :
    shiftDecrypt 26 3 (shiftEncrypt 26 3 m) = m :=
  shift_correct_on_alphabet 3 lower upper

theorem shift_candidate_count (ciphertext : Int) :
    (shiftCandidates ciphertext).length = 26 := by
  simp [shiftCandidates]

theorem shift_candidate_complete (ciphertext m : Int) (lower : 0 ≤ m) (upper : m < 26) :
    m ∈ shiftCandidates ciphertext := by
  let k := (ciphertext - m) % 26
  have h₁ : 0 ≤ k := Int.emod_nonneg _ (by decide)
  have h₂ : k < 26 := Int.emod_lt_of_pos _ (by decide)
  refine List.mem_map.mpr ⟨k.toNat, List.mem_range.mpr ((Int.toNat_lt h₁).mpr h₂), ?_⟩
  have hk : (k.toNat : Int) = k := Int.toNat_of_nonneg h₁
  rw [hk]
  unfold shiftDecrypt
  change (ciphertext - (ciphertext - m) % 26) % 26 = m
  rw [Int.sub_emod_emod]
  have eq : ciphertext - (ciphertext - m) = m := by omega
  rw [eq, Int.emod_eq_of_lt lower upper]

#print axioms caesar_known_shift
#print axioms shift_candidate_count
#print axioms shift_candidate_complete

end CryptoLean
