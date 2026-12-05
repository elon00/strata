import LeanVerify.Transitions
namespace LeanVerify
def strataSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strataMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
