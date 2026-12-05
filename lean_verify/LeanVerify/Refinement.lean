import LeanVerify.Correctness
namespace LeanVerify
def settlInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (settlMint settlInit 2 (2 * settlUnitCostWei)).isSome = true := by decide
example : settlMint { settlInit with locked := 2 } 1 settlUnitCostWei = none := by decide
example : settlAcceptOwner settlInit 0 = none := by decide
end LeanVerify
