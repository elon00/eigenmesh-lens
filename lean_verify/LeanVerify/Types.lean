-- Grounded in eigenmesh-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def eigenmesh_lensUnitCostWei : Nat := 100000
def eigenmesh_lensMaxCap : Nat := 10000
def eigenmesh_lensDecimals : Nat := 18
inductive EigenmeshLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
