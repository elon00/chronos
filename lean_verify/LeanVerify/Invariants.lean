import LeanVerify.Transitions
namespace LeanVerify
def chronosSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chronosMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
