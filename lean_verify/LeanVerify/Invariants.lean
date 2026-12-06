import LeanVerify.Transitions
namespace LeanVerify
def veris_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= veris_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
