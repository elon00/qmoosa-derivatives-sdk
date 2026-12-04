import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_derivatives_sdkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_derivatives_sdkMint qmoosa_derivatives_sdkInit 2 (2 * qmoosa_derivatives_sdkUnitCostWei)).isSome = true := by decide
example : qmoosa_derivatives_sdkMint { qmoosa_derivatives_sdkInit with locked := 2 } 1 qmoosa_derivatives_sdkUnitCostWei = none := by decide
example : qmoosa_derivatives_sdkAcceptOwner qmoosa_derivatives_sdkInit 0 = none := by decide
end LeanVerify
