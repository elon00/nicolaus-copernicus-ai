import LeanVerify.Correctness
namespace LeanVerify
def nicolaus_copernicus_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (nicolaus_copernicus_aiDisburse nicolaus_copernicus_aiInitReserve 7 200).isSome = true := by decide
example : nicolaus_copernicus_aiDisburse nicolaus_copernicus_aiInitReserve 9 200 = none := by decide
example : nicolaus_copernicus_aiDisburse nicolaus_copernicus_aiInitReserve 7 600 = none := by decide
end LeanVerify
