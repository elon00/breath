import LeanVerify.Transitions
namespace LeanVerify
def breathSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= breathMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
