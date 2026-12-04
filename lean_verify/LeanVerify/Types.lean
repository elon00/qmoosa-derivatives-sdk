-- Grounded in qmoosa-derivatives-sdk (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_derivatives_sdkUnitCostWei : Nat := 100000
def qmoosa_derivatives_sdkMaxCap : Nat := 10000
def qmoosa_derivatives_sdkDecimals : Nat := 18
inductive QmoosaDerivativesSdkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
