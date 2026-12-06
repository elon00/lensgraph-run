import LeanVerify.Transitions
namespace LeanVerify
def lensgraph_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lensgraph_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
