import LeanVerify.Transitions
namespace LeanVerify
def devgate_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= devgate_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
