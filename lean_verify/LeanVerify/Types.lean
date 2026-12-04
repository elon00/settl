-- Grounded in settl (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def settlUnitCostWei : Nat := 1
def settlMaxCap : Nat := 10000
def settlDecimals : Nat := 9
inductive SettlErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
