-- Grounded in chronos (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chronosUnitCostWei : Nat := 100000
def chronosMaxCap : Nat := 10000
def chronosDecimals : Nat := 18
inductive ChronosErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
