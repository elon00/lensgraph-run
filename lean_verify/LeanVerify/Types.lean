-- Grounded in lensgraph-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lensgraph_runUnitCostWei : Nat := 100000
def lensgraph_runMaxCap : Nat := 10000
def lensgraph_runDecimals : Nat := 18
inductive LensgraphRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
