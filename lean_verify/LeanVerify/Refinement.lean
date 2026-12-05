import LeanVerify.Correctness
namespace LeanVerify
def eigenmesh_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (eigenmesh_lensMint eigenmesh_lensInit 2 (2 * eigenmesh_lensUnitCostWei)).isSome = true := by decide
example : eigenmesh_lensMint { eigenmesh_lensInit with locked := 2 } 1 eigenmesh_lensUnitCostWei = none := by decide
example : eigenmesh_lensAcceptOwner eigenmesh_lensInit 0 = none := by decide
end LeanVerify
