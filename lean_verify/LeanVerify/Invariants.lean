import LeanVerify.Transitions
namespace LeanVerify
def z3proof_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= z3proof_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
