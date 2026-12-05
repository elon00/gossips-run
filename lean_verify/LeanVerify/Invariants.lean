import LeanVerify.Transitions
namespace LeanVerify
def gossips_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gossips_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
