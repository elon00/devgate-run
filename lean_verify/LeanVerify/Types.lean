-- Grounded in devgate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def devgate_runUnitCostWei : Nat := 100000
def devgate_runMaxCap : Nat := 10000
def devgate_runDecimals : Nat := 18
inductive DevgateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
