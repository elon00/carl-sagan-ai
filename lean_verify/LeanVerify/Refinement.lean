import LeanVerify.Correctness
namespace LeanVerify
def carl_sagan_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (carl_sagan_aiDisburse carl_sagan_aiInitReserve 7 200).isSome = true := by decide
example : carl_sagan_aiDisburse carl_sagan_aiInitReserve 9 200 = none := by decide
example : carl_sagan_aiDisburse carl_sagan_aiInitReserve 7 600 = none := by decide
end LeanVerify
