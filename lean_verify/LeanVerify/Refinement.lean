import LeanVerify.Correctness
namespace LeanVerify
def holothuroidea_cucumber_filterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (holothuroidea_cucumber_filterMint holothuroidea_cucumber_filterInit 2 (2 * holothuroidea_cucumber_filterUnitCostWei)).isSome = true := by decide
example : holothuroidea_cucumber_filterMint { holothuroidea_cucumber_filterInit with locked := 2 } 1 holothuroidea_cucumber_filterUnitCostWei = none := by decide
example : holothuroidea_cucumber_filterAcceptOwner holothuroidea_cucumber_filterInit 0 = none := by decide
end LeanVerify
