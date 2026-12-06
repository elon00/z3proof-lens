import LeanVerify.Transitions
namespace LeanVerify
def z3proof_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= z3proof_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
