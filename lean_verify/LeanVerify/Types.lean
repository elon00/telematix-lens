-- Grounded in telematix-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def telematix_lensUnitCostWei : Nat := 100000
def telematix_lensMaxCap : Nat := 10000
def telematix_lensDecimals : Nat := 18
inductive TelematixLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
