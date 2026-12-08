import LeanVerify.Transitions
namespace LeanVerify
def pope_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pope_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
