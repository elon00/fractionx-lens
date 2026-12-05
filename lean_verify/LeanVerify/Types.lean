-- Grounded in fractionx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fractionx_lensUnitCostWei : Nat := 100000
def fractionx_lensMaxCap : Nat := 10000
def fractionx_lensDecimals : Nat := 18
inductive FractionxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
