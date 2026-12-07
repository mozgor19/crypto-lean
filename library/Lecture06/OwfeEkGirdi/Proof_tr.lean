import CryptoLean.Common.FiniteExperiment

namespace CryptoLean

def attachArgument (f : X → Y) (xr : X × R) : Y × R :=
  (f xr.1, xr.2)

def projectedInverter (invert : Y × R → X × R) (r : R) (y : Y) : X :=
  (invert (y, r)).1

theorem attach_argument_inversion [DecidableEq Y] [DecidableEq R]
    (f : X → Y) (invert : Y × R → X × R) (trials : List (X × R)) :
    eventCount trials (fun xr => decide
      (attachArgument f (invert (attachArgument f xr)) = attachArgument f xr)) ≤
    eventCount trials (fun xr => decide (f (projectedInverter invert xr.2 (f xr.1)) = f xr.1)) := by
  apply List.countP_mono_left
  intro xr _ h
  exact decide_eq_true (congrArg Prod.fst (of_decide_eq_true h))

#print axioms attach_argument_inversion

end CryptoLean
