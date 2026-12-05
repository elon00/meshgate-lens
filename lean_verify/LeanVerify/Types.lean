-- Grounded in meshgate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meshgate_lensUnitCostWei : Nat := 100000
def meshgate_lensMaxCap : Nat := 10000
def meshgate_lensDecimals : Nat := 18
inductive MeshgateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
