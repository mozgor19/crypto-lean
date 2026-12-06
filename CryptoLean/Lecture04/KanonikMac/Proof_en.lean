import Std

namespace CryptoLean

/-- With canonical tag verification, a valid pair for a previously queried
message is exactly the pair already returned by the signing oracle. -/
theorem canonical_mac_fresh_message {M T : Type} (tag : M → T) (queries : List M)
    (m : M) (t : T) (valid : t = tag m) :
    (m, t) ∉ queries.map (fun x => (x, tag x)) ↔ m ∉ queries := by
  subst t
  constructor
  · intro fresh seen
    exact fresh (List.mem_map.mpr ⟨m, seen, rfl⟩)
  · intro fresh seen
    obtain ⟨x, hx, he⟩ := List.mem_map.mp seen
    have hm : x = m := congrArg Prod.fst he
    exact fresh (hm ▸ hx)

#print axioms canonical_mac_fresh_message

end CryptoLean
