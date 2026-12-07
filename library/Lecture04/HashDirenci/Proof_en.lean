import Std

namespace CryptoLean

/-- Lifting a target-specific second-preimage algorithm into a collision
experiment by sampling the target with the same input distribution. -/
def secondPreimage (hash : M → D) (find : M → M) (target : M) : Prop :=
  find target ≠ target ∧ hash (find target) = hash target

def collisionPair (hash : M → D) (pair : M × M) : Prop :=
  pair.1 ≠ pair.2 ∧ hash pair.1 = hash pair.2

theorem second_preimage_collision_event (hash : M → D) (find : M → M) (target : M) :
    secondPreimage hash find target ↔ collisionPair hash (find target, target) :=
  Iff.rfl

theorem no_collision_no_second_preimage (hash : M → D)
    (noCollision : ∀ pair : M × M, ¬ collisionPair hash pair)
    (find : M → M) (target : M) : ¬ secondPreimage hash find target :=
  noCollision (find target, target)

#print axioms second_preimage_collision_event
#print axioms no_collision_no_second_preimage

end CryptoLean
