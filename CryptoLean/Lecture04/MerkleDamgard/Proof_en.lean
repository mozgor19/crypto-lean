import Std

namespace CryptoLean

def HasCollision (f : A → B) : Prop :=
  ∃ x y, x ≠ y ∧ f x = f y

def compressBlocks (compress : S × B → S) (initial : S) (blocks : List B) : S :=
  blocks.foldl (fun state block => compress (state, block)) initial

theorem compress_equal_length_collision {compress : S × B → S} {initial : S}
    (xs ys : List B) (sameLength : xs.length = ys.length)
    (distinct : xs ≠ ys)
    (sameHash : compressBlocks compress initial xs = compressBlocks compress initial ys) :
    HasCollision compress := by
  suffices backward : ∀ (as bs : List B), as.length = bs.length → as ≠ bs →
      compressBlocks compress initial as.reverse = compressBlocks compress initial bs.reverse →
      HasCollision compress by
    apply backward xs.reverse ys.reverse (by simpa) _ (by simpa)
    intro h
    exact distinct (by simpa using congrArg List.reverse h)
  intro as
  induction as with
  | nil =>
    intro bs hlength hne _
    have h : bs = [] := List.length_eq_zero_iff.mp hlength.symm
    exact False.elim (hne h.symm)
  | cons x as ih =>
    intro bs hlength hne heq
    cases bs with
    | nil => simp at hlength
    | cons y bs =>
      have hlen : as.length = bs.length := by simpa using hlength
      let left := (compressBlocks compress initial as.reverse, x)
      let right := (compressBlocks compress initial bs.reverse, y)
      have he : compress left = compress right := by
        simpa [compressBlocks, List.foldl_append, left, right] using heq
      classical
      by_cases h : left = right
      · have hy : x = y := congrArg Prod.snd h
        have hx : as ≠ bs := fun h => hne (by rw [h, hy])
        exact ih bs hlen hx (congrArg Prod.fst h)
      · exact ⟨left, right, h, he⟩

theorem merkle_damgard_collision (compress : S × B → S) (initial : S)
    (encodeLength : Nat → B) (xs ys : List B)
    (lengthEncoding : encodeLength xs.length = encodeLength ys.length → xs.length = ys.length)
    (distinct : xs ≠ ys)
    (sameHash : compressBlocks compress initial (xs ++ [encodeLength xs.length]) =
      compressBlocks compress initial (ys ++ [encodeLength ys.length])) :
    HasCollision compress := by
  let left := (compressBlocks compress initial xs, encodeLength xs.length)
  let right := (compressBlocks compress initial ys, encodeLength ys.length)
  have he : compress left = compress right := by
    simpa [compressBlocks, List.foldl_append, left, right] using sameHash
  classical
  by_cases h : left = right
  · exact compress_equal_length_collision xs ys (lengthEncoding (congrArg Prod.snd h))
      distinct (congrArg Prod.fst h)
  · exact ⟨left, right, h, he⟩

#print axioms compress_equal_length_collision
#print axioms merkle_damgard_collision

end CryptoLean
