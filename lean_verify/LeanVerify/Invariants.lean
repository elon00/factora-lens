import LeanVerify.Transitions
namespace LeanVerify
def factora_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= factora_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
