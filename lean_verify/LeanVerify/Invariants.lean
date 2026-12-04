import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_derivatives_sdkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_derivatives_sdkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
