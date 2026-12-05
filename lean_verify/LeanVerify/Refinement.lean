import LeanVerify.Correctness
namespace LeanVerify
def ernst_mach_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (ernst_mach_aiDisburse ernst_mach_aiInitReserve 7 200).isSome = true := by decide
example : ernst_mach_aiDisburse ernst_mach_aiInitReserve 9 200 = none := by decide
example : ernst_mach_aiDisburse ernst_mach_aiInitReserve 7 600 = none := by decide
end LeanVerify
