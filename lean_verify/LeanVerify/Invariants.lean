import LeanVerify.Transitions
namespace LeanVerify
def holothuroidea_cucumber_filterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= holothuroidea_cucumber_filterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
