import Std

namespace CryptoLean

/-- Taze mesaj ya taze özete gider ya da daha önce imzalanmış bir mesajla çakışma tanığı sağlar. -/
theorem hash_and_sign_cases (hash : M → D) (queries : List M) (message : M)
    (fresh : message ∉ queries) :
    hash message ∉ queries.map hash ∨
      ∃ earlier ∈ queries, earlier ≠ message ∧ hash earlier = hash message := by
  classical
  by_cases queried : hash message ∈ queries.map hash
  · obtain ⟨earlier, seen, same⟩ := List.mem_map.mp queried
    exact Or.inr ⟨earlier, seen, fun he => fresh (he ▸ seen), same⟩
  · exact Or.inl queried

#print axioms hash_and_sign_cases

end CryptoLean
