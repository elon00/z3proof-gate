import LeanVerify.Correctness
namespace LeanVerify
def z3proof_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (z3proof_gateMint z3proof_gateInit 2 (2 * z3proof_gateUnitCostWei)).isSome = true := by decide
example : z3proof_gateMint { z3proof_gateInit with locked := 2 } 1 z3proof_gateUnitCostWei = none := by decide
example : z3proof_gateAcceptOwner z3proof_gateInit 0 = none := by decide
end LeanVerify
