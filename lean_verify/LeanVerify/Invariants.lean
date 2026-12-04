import LeanVerify.Transitions
namespace LeanVerify
def settlSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= settlMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
