-- Grounded in quotex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quotexUnitCostWei : Nat := 1
def quotexMaxCap : Nat := 10000
def quotexDecimals : Nat := 9
inductive QuotexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
