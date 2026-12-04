import LeanVerify.Transitions
namespace LeanVerify
def societSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= societMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
