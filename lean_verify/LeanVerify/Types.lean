-- Grounded in crestz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crestzUnitCostWei : Nat := 1
def crestzMaxCap : Nat := 10000
def crestzDecimals : Nat := 9
inductive CrestzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
