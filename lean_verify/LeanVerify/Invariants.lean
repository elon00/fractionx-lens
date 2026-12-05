import LeanVerify.Transitions
namespace LeanVerify
def fractionx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fractionx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
