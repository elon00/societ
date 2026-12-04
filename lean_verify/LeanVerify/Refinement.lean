import LeanVerify.Correctness
namespace LeanVerify
def societInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (societMint societInit 2 (2 * societUnitCostWei)).isSome = true := by decide
example : societMint { societInit with locked := 2 } 1 societUnitCostWei = none := by decide
example : societAcceptOwner societInit 0 = none := by decide
end LeanVerify
