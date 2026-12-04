import LeanVerify.Transitions
namespace LeanVerify
def agentxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= agentxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
