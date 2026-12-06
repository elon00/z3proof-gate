-- Grounded in z3proof-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def z3proof_gateUnitCostWei : Nat := 100000
def z3proof_gateMaxCap : Nat := 10000
def z3proof_gateDecimals : Nat := 18
inductive Z3ProofGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
