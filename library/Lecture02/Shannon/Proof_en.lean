import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Uniformity of the induced key measure, and unique reachability of each
ciphertext from each message, characterize finite perfect secrecy. -/
theorem shannon_equal_spaces [DecidableEq K] [DecidableEq C]
    (messages : List M) (keys draws : List K) (ciphertexts : List C)
    (enc : K → M → C) (dec : K → C → M)
    (m₀ : M)
    (allKeys : ∀ k, k ∈ keys) (allCiphertexts : ∀ c, c ∈ ciphertexts)
    (distinctMessages : messages.Nodup)
    (_distinctKeys : keys.Nodup) (_distinctCiphertexts : ciphertexts.Nodup)
    (sameKeySize : messages.length = keys.length)
    (sameCipherSize : messages.length = ciphertexts.length)
    (nonempty : draws ≠ []) (correct : ∀ k m, dec k (enc k m) = m) :
    (∀ m m' c, outcomeCount (draws.map (fun k => enc k m)) c =
      outcomeCount (draws.map (fun k => enc k m')) c) ↔
    (∀ k k', outcomeCount draws k = outcomeCount draws k') ∧
      (∀ m c, ∃ k, ∀ j, enc j m = c ↔ j = k) := by
  constructor
  · intro secret
    classical
    obtain ⟨k₀, hk₀⟩ := List.exists_mem_of_ne_nil draws nonempty
    have reach (m : M) (c : C) : ∃ k : K, enc k m = c := by
      have injective (x y : M) (h : enc k₀ x = enc k₀ y) : x = y := by
        simpa only [correct] using congrArg (dec k₀) h
      have hc := complete_of_nodup_subset_same_length
        (nodup_map_of_injective distinctMessages (enc k₀) injective)
        (fun x _ => allCiphertexts x) (by simpa only [List.length_map] using sameCipherSize)
        c (allCiphertexts c)
      obtain ⟨m', _, hm'⟩ := List.mem_map.mp hc
      have hp : 0 < outcomeCount (draws.map (fun k => enc k m)) c := by
        rw [secret m m' c]
        exact List.count_pos_iff.mpr (List.mem_map.mpr ⟨k₀, hk₀, hm'⟩)
      obtain ⟨k, _, hk⟩ := List.mem_map.mp (List.count_pos_iff.mp hp)
      exact ⟨k, hk⟩
    let pick (c : C) (m : M) : K := Classical.choose (reach m c)
    have hit (c : C) (m : M) : enc (pick c m) m = c :=
      Classical.choose_spec (reach m c)
    have read (c : C) (m : M) : dec (pick c m) c = m := by
      calc
        dec (pick c m) c = dec (pick c m) (enc (pick c m) m) :=
          congrArg (dec (pick c m)) (hit c m).symm
        _ = m := correct (pick c m) m
    have covers (c : C) (k : K) : ∃ m : M, pick c m = k := by
      have injective (x y : M) (h : pick c x = pick c y) : x = y := by
        rw [← read c x, ← read c y, h]
      have hk := complete_of_nodup_subset_same_length
        (nodup_map_of_injective distinctMessages (pick c) injective)
        (fun x _ => allKeys x) (by simpa only [List.length_map] using sameKeySize)
        k (allKeys k)
      obtain ⟨m, _, hm⟩ := List.mem_map.mp hk
      exact ⟨m, hm⟩
    have fiber (m : M) (c : C) (j : K) : enc j m = c ↔ j = pick c m := by
      constructor
      · intro h
        obtain ⟨m', hj⟩ := covers c j
        have hm : m' = m := by
          rw [← read c m', hj, ← h, correct]
        rw [hm] at hj
        exact hj.symm
      · rintro rfl
        exact hit c m
    refine ⟨?_, fun m c => ⟨pick c m, fiber m c⟩⟩
    intro k k'
    let c := enc k₀ m₀
    obtain ⟨m, hk⟩ := covers c k
    obtain ⟨m', hk'⟩ := covers c k'
    rw [← hk, ← hk',
      ← count_map_eq_count_preimage draws _ (pick c m) c (fiber m c),
      ← count_map_eq_count_preimage draws _ (pick c m') c (fiber m' c)]
    exact secret m m' c
  · rintro ⟨uniform, unique⟩ m m' c
    obtain ⟨k, fiber⟩ := unique m c
    obtain ⟨k', fiber'⟩ := unique m' c
    rw [count_map_eq_count_preimage draws _ k c fiber,
      count_map_eq_count_preimage draws _ k' c fiber', uniform k k']

#print axioms shannon_equal_spaces

end CryptoLean
