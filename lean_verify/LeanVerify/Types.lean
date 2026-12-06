-- Grounded in somnia-stoploss-guardian-ai (contracts/SOMSTOPProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_stoploss_guardian_aiUnitCostWei : Nat := 100000
def somnia_stoploss_guardian_aiMaxCap : Nat := 10000
def somnia_stoploss_guardian_aiDecimals : Nat := 9
inductive SomniaStoplossGuardianAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
