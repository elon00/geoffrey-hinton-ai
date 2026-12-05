import LeanVerify.Transitions
namespace LeanVerify
def geoffrey_hinton_aiCurvePrice (supply : Nat) : Nat :=
  geoffrey_hinton_aiInitialPrice + geoffrey_hinton_aiSlope * supply
end LeanVerify
