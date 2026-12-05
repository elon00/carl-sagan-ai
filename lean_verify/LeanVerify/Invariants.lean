import LeanVerify.Transitions
namespace LeanVerify
def carl_sagan_aiCurvePrice (supply : Nat) : Nat :=
  carl_sagan_aiInitialPrice + carl_sagan_aiSlope * supply
end LeanVerify
