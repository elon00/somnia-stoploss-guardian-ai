import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_stoploss_guardian_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_stoploss_guardian_aiMint st amt val = none := by
  simp [somnia_stoploss_guardian_aiMint, hLock]

theorem somnia_stoploss_guardian_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_stoploss_guardian_aiUnitCostWei) : somnia_stoploss_guardian_aiMint st amt val = none := by
  unfold somnia_stoploss_guardian_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_stoploss_guardian_ai_zero_owner_rejected (st : ContractState) :
    somnia_stoploss_guardian_aiAcceptOwner st 0 = none := by
  simp [somnia_stoploss_guardian_aiAcceptOwner]
end LeanVerify
