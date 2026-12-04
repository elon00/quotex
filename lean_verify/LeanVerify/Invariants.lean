import LeanVerify.Transitions
namespace LeanVerify
def quotexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quotexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
