import CryptoLean.Common.Group
import CryptoLean.Common.FiniteExperiment

namespace CryptoLean
open GroupLaw

variable {G : Type u} [GroupLaw G]

theorem group_left_translation (m g c : G) : m * g = c ↔ g = inv m * c := by
  constructor
  · intro he
    have h := congrArg (inv m * ·) he
    simpa only [← assoc, inv_mul, one_mul] using h
  · rintro rfl
    rw [← assoc, mul_inv, one_mul]

theorem group_left_translation_count [DecidableEq G] (keys : List G)
    (nodup : keys.Nodup) (complete : ∀ g, g ∈ keys) (m c : G) :
    outcomeCount (keys.map (m * ·)) c = 1 := by
  rw [count_map_eq_count_preimage keys (m * ·) (inv m * c) c
    (fun g => group_left_translation m g c)]
  exact count_eq_one_of_nodup nodup (complete _)

#print axioms group_left_translation
#print axioms group_left_translation_count

end CryptoLean
