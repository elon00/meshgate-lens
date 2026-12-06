import LeanVerify.Transitions
namespace LeanVerify
def meshgate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= meshgate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
