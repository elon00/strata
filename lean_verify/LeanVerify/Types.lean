-- Grounded in strata (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strataUnitCostWei : Nat := 1
def strataMaxCap : Nat := 10000
def strataDecimals : Nat := 9
inductive StrataErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
