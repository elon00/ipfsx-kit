import LeanVerify.Transitions
namespace LeanVerify
def ipfsx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ipfsx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
