import LeanVerify.Transitions
namespace LeanVerify
def transformers_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= transformers_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
