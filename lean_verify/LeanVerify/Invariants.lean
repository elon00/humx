import LeanVerify.Transitions
namespace LeanVerify
def humxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= humxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
