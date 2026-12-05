import LeanVerify.Correctness
namespace LeanVerify
def michael_smith_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (michael_smith_aiDisburse michael_smith_aiInitReserve 7 200).isSome = true := by decide
example : michael_smith_aiDisburse michael_smith_aiInitReserve 9 200 = none := by decide
example : michael_smith_aiDisburse michael_smith_aiInitReserve 7 600 = none := by decide
end LeanVerify
