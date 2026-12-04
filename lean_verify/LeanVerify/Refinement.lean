import LeanVerify.Correctness
namespace LeanVerify
def breathInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (breathMint breathInit 2 (2 * breathUnitCostWei)).isSome = true := by decide
example : breathMint { breathInit with locked := 2 } 1 breathUnitCostWei = none := by decide
example : breathAcceptOwner breathInit 0 = none := by decide
end LeanVerify
