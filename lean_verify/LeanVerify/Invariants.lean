import LeanVerify.Transitions
namespace LeanVerify
def string_theory_vibrationSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= string_theory_vibrationMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
