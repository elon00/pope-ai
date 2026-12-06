import LeanVerify.Correctness
namespace LeanVerify
def pope_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pope_aiMint pope_aiInit 2 (2 * pope_aiUnitCostWei)).isSome = true := by decide
example : pope_aiMint { pope_aiInit with locked := 2 } 1 pope_aiUnitCostWei = none := by decide
example : pope_aiAcceptOwner pope_aiInit 0 = none := by decide
end LeanVerify
