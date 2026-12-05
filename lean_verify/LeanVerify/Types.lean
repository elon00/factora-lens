-- Grounded in factora-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def factora_lensUnitCostWei : Nat := 100000
def factora_lensMaxCap : Nat := 10000
def factora_lensDecimals : Nat := 18
inductive FactoraLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
