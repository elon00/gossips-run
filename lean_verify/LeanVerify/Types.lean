-- Grounded in gossips-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gossips_runUnitCostWei : Nat := 100000
def gossips_runMaxCap : Nat := 10000
def gossips_runDecimals : Nat := 18
inductive GossipsRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
