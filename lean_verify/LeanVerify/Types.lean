-- Grounded in nemesis-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nemesis_lensUnitCostWei : Nat := 100000
def nemesis_lensMaxCap : Nat := 10000
def nemesis_lensDecimals : Nat := 18
inductive NemesisLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
