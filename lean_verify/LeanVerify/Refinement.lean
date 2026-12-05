import LeanVerify.Correctness
namespace LeanVerify
def ipfsx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ipfsx_kitMint ipfsx_kitInit 2 (2 * ipfsx_kitUnitCostWei)).isSome = true := by decide
example : ipfsx_kitMint { ipfsx_kitInit with locked := 2 } 1 ipfsx_kitUnitCostWei = none := by decide
example : ipfsx_kitAcceptOwner ipfsx_kitInit 0 = none := by decide
end LeanVerify
