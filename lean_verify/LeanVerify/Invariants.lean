import LeanVerify.Transitions
namespace LeanVerify
def telematix_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= telematix_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
