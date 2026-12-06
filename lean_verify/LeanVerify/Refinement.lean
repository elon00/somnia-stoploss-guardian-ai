import LeanVerify.Correctness
namespace LeanVerify
def somnia_stoploss_guardian_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_stoploss_guardian_aiMint somnia_stoploss_guardian_aiInit 2 (2 * somnia_stoploss_guardian_aiUnitCostWei)).isSome = true := by decide
example : somnia_stoploss_guardian_aiMint { somnia_stoploss_guardian_aiInit with locked := 2 } 1 somnia_stoploss_guardian_aiUnitCostWei = none := by decide
example : somnia_stoploss_guardian_aiAcceptOwner somnia_stoploss_guardian_aiInit 0 = none := by decide
end LeanVerify
