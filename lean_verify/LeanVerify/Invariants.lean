import LeanVerify.Transitions
namespace LeanVerify
def somnia_stoploss_guardian_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_stoploss_guardian_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
