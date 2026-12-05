import LeanVerify.Transitions
namespace LeanVerify
def eigenmesh_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= eigenmesh_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
