import LeanVerify.Transitions
namespace LeanVerify
def michael_smith_aiCurvePrice (supply : Nat) : Nat :=
  michael_smith_aiInitialPrice + michael_smith_aiSlope * supply
end LeanVerify
