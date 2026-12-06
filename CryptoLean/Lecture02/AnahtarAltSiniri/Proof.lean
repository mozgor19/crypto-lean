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

#print axioms key_space_lower_bound
#print axioms perfect_secrecy_key_space_lower_bound

end CryptoLean
