-- Grounded in partitionx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def partitionx_lensUnitCostWei : Nat := 100000
def partitionx_lensMaxCap : Nat := 10000
def partitionx_lensDecimals : Nat := 18
inductive PartitionxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
