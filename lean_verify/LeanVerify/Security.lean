import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_derivatives_sdk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_derivatives_sdkMint st amt val = none := by
  simp [qmoosa_derivatives_sdkMint, hLock]

theorem qmoosa_derivatives_sdk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_derivatives_sdkUnitCostWei) : qmoosa_derivatives_sdkMint st amt val = none := by
  unfold qmoosa_derivatives_sdkMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_derivatives_sdk_zero_owner_rejected (st : ContractState) :
    qmoosa_derivatives_sdkAcceptOwner st 0 = none := by
  simp [qmoosa_derivatives_sdkAcceptOwner]
end LeanVerify
