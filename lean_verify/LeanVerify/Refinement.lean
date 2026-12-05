import LeanVerify.Correctness
namespace LeanVerify
def strataInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strataMint strataInit 2 (2 * strataUnitCostWei)).isSome = true := by decide
example : strataMint { strataInit with locked := 2 } 1 strataUnitCostWei = none := by decide
example : strataAcceptOwner strataInit 0 = none := by decide
end LeanVerify
