import LeanVerify.Transitions
namespace LeanVerify
def haliotis_abalone_nacreSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= haliotis_abalone_nacreMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
