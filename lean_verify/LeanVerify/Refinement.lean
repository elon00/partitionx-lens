import LeanVerify.Correctness
namespace LeanVerify
def partitionx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (partitionx_lensMint partitionx_lensInit 2 (2 * partitionx_lensUnitCostWei)).isSome = true := by decide
example : partitionx_lensMint { partitionx_lensInit with locked := 2 } 1 partitionx_lensUnitCostWei = none := by decide
example : partitionx_lensAcceptOwner partitionx_lensInit 0 = none := by decide
end LeanVerify
