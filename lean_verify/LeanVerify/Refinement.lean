import LeanVerify.Correctness
namespace LeanVerify
def meshgate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meshgate_lensMint meshgate_lensInit 2 (2 * meshgate_lensUnitCostWei)).isSome = true := by decide
example : meshgate_lensMint { meshgate_lensInit with locked := 2 } 1 meshgate_lensUnitCostWei = none := by decide
example : meshgate_lensAcceptOwner meshgate_lensInit 0 = none := by decide
end LeanVerify
