import LeanVerify.Transitions
namespace LeanVerify
def warxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= warxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
