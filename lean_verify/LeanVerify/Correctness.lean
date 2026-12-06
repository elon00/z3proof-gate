import LeanVerify.Security
namespace LeanVerify
theorem z3proof_gate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : z3proof_gateMint st amt val = some st') :
    st'.totalSupply <= z3proof_gateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold z3proof_gateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem z3proof_gate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : z3proof_gateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold z3proof_gateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
