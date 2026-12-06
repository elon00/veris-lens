-- Grounded in veris-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veris_lensUnitCostWei : Nat := 100000
def veris_lensMaxCap : Nat := 10000
def veris_lensDecimals : Nat := 18
inductive VerisLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
