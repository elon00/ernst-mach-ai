import LeanVerify.Transitions
namespace LeanVerify
def ernst_mach_aiCurvePrice (supply : Nat) : Nat :=
  ernst_mach_aiInitialPrice + ernst_mach_aiSlope * supply
end LeanVerify
