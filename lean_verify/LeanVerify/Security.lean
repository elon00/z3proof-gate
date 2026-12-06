import LeanVerify.Invariants
namespace LeanVerify
theorem z3proof_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : z3proof_gateMint st amt val = none := by
  simp [z3proof_gateMint, hLock]

theorem z3proof_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * z3proof_gateUnitCostWei) : z3proof_gateMint st amt val = none := by
  unfold z3proof_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem z3proof_gate_zero_owner_rejected (st : ContractState) :
    z3proof_gateAcceptOwner st 0 = none := by
  simp [z3proof_gateAcceptOwner]
end LeanVerify
