import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Fixed ciphertext support across all messages makes decryption surjective
from an appropriate subset of the key space onto the message space. -/
theorem key_space_lower_bound [DecidableEq K] (messages : List M) (keys : List K)
    (enc : K → M → C) (dec : K → C → M) (ciphertext : C)
    (distinctMessages : messages.Nodup)
    (reachable : ∀ m : M, ∃ k ∈ keys, enc k m = ciphertext)
    (correct : ∀ k m, dec k (enc k m) = m) :
    messages.length ≤ keys.length := by
  classical
  let pick (m : M) : K := Classical.choose (reachable m)
  have pick_spec (m : M) : pick m ∈ keys ∧ enc (pick m) m = ciphertext :=
    Classical.choose_spec (reachable m)
  have decoded (m : M) : dec (pick m) ciphertext = m := by
    rw [← (pick_spec m).2, correct]
  have injective (m m' : M) (h : pick m = pick m') : m = m' := by
    rw [← decoded m, ← decoded m', h]
  have subset : ∀ k ∈ messages.map pick, k ∈ keys := by
    intro k hk
    rcases List.mem_map.mp hk with ⟨m, _, rfl⟩
    exact (pick_spec m).1
  simpa only [List.length_map] using
    nodup_subset_length (nodup_map_of_injective distinctMessages pick injective) subset

/-- Derive the required common support point from equal ciphertext
counts and any positive-mass key of a nonempty experiment. -/
theorem perfect_secrecy_key_space_lower_bound [DecidableEq K] [DecidableEq C]
    (messages : List M) (keys draws : List K) (m₀ : M) (k₀ : K)
    (enc : K → M → C) (dec : K → C → M) (distinctMessages : messages.Nodup)
    (drawInSpace : ∀ k ∈ draws, k ∈ keys) (positive : k₀ ∈ draws)
    (correct : ∀ k m, dec k (enc k m) = m)
    (secret : ∀ m m' c, outcomeCount (draws.map (fun k => enc k m)) c =
      outcomeCount (draws.map (fun k => enc k m')) c) :
    messages.length ≤ keys.length := by
  let c := enc k₀ m₀
  have hc : c ∈ draws.map (fun k => enc k m₀) := List.mem_map.mpr ⟨k₀, positive, rfl⟩
  have hcount : 0 < outcomeCount (draws.map (fun k => enc k m₀)) c :=
    List.count_pos_iff.mpr hc
  apply key_space_lower_bound messages keys enc dec c distinctMessages _ correct
  intro m
  have hpos : 0 < outcomeCount (draws.map (fun k => enc k m)) c := by
    rw [secret m m₀ c]
    exact hcount
  obtain ⟨k, hk, he⟩ := List.mem_map.mp (List.count_pos_iff.mp hpos)
  exact ⟨k, drawInSpace k hk, he⟩

/-- Correctness with extra encryption randomness gives the same key-space
bound. The selection of one key per message discards the coin witness. -/
theorem randomized_perfect_secrecy_key_space_lower_bound [DecidableEq K] [DecidableEq C]
    (messages : List M) (keys : List K) (draws : List (K × R))
    (m₀ : M) (exampleDraw : K × R) (enc : K → M → R → C) (dec : K → C → M)
    (distinctMessages : messages.Nodup)
    (drawInSpace : ∀ kr ∈ draws, kr.1 ∈ keys) (positive : exampleDraw ∈ draws)
    (correct : ∀ k m r, dec k (enc k m r) = m)
    (secret : ∀ m m' c, outcomeCount (draws.map (fun kr => enc kr.1 m kr.2)) c =
      outcomeCount (draws.map (fun kr => enc kr.1 m' kr.2)) c) :
    messages.length ≤ keys.length := by
  classical
  let c := enc exampleDraw.1 m₀ exampleDraw.2
  have hc : c ∈ draws.map (fun kr => enc kr.1 m₀ kr.2) :=
    List.mem_map.mpr ⟨exampleDraw, positive, rfl⟩
  have hit (m : M) : ∃ kr ∈ draws, enc kr.1 m kr.2 = c := by
    have hm : 0 < outcomeCount (draws.map (fun kr => enc kr.1 m kr.2)) c := by
      rw [secret m m₀ c]
      exact List.count_pos_iff.mpr hc
    exact List.mem_map.mp (List.count_pos_iff.mp hm)
  let pick (m : M) : K × R := Classical.choose (hit m)
  have spec (m : M) : pick m ∈ draws ∧ enc (pick m).1 m (pick m).2 = c :=
    Classical.choose_spec (hit m)
  have read (m : M) : dec (pick m).1 c = m := by
    have h := congrArg (dec (pick m).1) (spec m).2
    rw [correct] at h
    exact h.symm
  have injective (m m' : M) (same : (pick m).1 = (pick m').1) : m = m' := by
    rw [← read m, ← read m', same]
  have subset : ∀ k ∈ messages.map (fun m => (pick m).1), k ∈ keys := by
    intro k hk
    obtain ⟨m, _, rfl⟩ := List.mem_map.mp hk
    exact drawInSpace _ (spec m).1
  simpa only [List.length_map] using nodup_subset_length
    (nodup_map_of_injective distinctMessages (fun m => (pick m).1) injective) subset

#print axioms key_space_lower_bound
#print axioms perfect_secrecy_key_space_lower_bound
#print axioms randomized_perfect_secrecy_key_space_lower_bound

end CryptoLean
