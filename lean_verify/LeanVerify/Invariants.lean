import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_derivatives_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_derivatives_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
