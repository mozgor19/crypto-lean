import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

/-- Her iki rastgelelik kaynağını etkin anahtarda birleştir. Özgün çözme fonksiyonu şifreleme paralarını kullanmaz. -/
def pairCoins (seeds : List S) (coins : List R) : List (S × R) :=
  seeds.flatMap fun s => coins.map (fun r => (s, r))

theorem absorb_coins_distribution (seeds : List S) (coins : List R)
    (generate : S → K) (enc : K → M → R → C) (m : M) :
    (pairCoins seeds coins).map (fun sr => enc (generate sr.1) m sr.2) =
      seeds.flatMap (fun s => coins.map (enc (generate s) m)) := by
  simp [pairCoins, List.map_flatMap, List.map_map, Function.comp_def]

theorem absorb_coins_correct (generate : S → K) (enc : K → M → R → C)
    (dec : K → C → M)
    (correct : ∀ k m r, dec k (enc k m r) = m)
    (seed : S × R) (m : M) :
    dec (generate seed.1) (enc (generate seed.1) m seed.2) = m :=
  correct (generate seed.1) m seed.2

#print axioms absorb_coins_distribution
#print axioms absorb_coins_correct

end CryptoLean
