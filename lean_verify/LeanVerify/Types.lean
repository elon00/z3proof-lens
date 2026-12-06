-- Grounded in z3proof-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def z3proof_lensUnitCostWei : Nat := 100000
def z3proof_lensMaxCap : Nat := 10000
def z3proof_lensDecimals : Nat := 18
inductive Z3ProofLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
