import CryptoLean.Lecture04.KanonikMac.Proof

namespace CryptoLean

def etmEncrypt (enc : M → C) (tag : C → T) (message : M) : C × T :=
  let c := enc message
  (c, tag c)

def etmDecrypt [DecidableEq T] (dec : C → Option M) (tag : C → T)
    (packet : C × T) : Option M :=
  if packet.2 = tag packet.1 then dec packet.1 else none

theorem etm_correct [DecidableEq T] (enc : M → C) (dec : C → Option M) (tag : C → T)
    (correct : ∀ m, dec (enc m) = some m) (message : M) :
    etmDecrypt dec tag (etmEncrypt enc tag message) = some message := by
  simp [etmEncrypt, etmDecrypt, correct]

theorem etm_reject_unverified [DecidableEq T] (dec : C → Option M) (tag : C → T)
    (packet : C × T) (bad : packet.2 ≠ tag packet.1) :
    etmDecrypt dec tag packet = none := by
  simp [etmDecrypt, bad]

theorem etm_new_valid_ciphertext {C T : Type} (tag : C → T) (issued : List C)
    (packet : C × T) (valid : packet.2 = tag packet.1)
    (fresh : packet ∉ issued.map (fun c => (c, tag c))) : packet.1 ∉ issued := by
  cases packet with
  | mk c t => exact (canonical_mac_fresh_message tag issued c t valid).mp fresh

#print axioms etm_correct
#print axioms etm_reject_unverified
#print axioms etm_new_valid_ciphertext

end CryptoLean
