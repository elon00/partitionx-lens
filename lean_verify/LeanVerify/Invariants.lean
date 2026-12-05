import LeanVerify.Transitions
namespace LeanVerify
def partitionx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= partitionx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
