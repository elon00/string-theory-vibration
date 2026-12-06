import LeanVerify.Security
namespace LeanVerify
theorem string_theory_vibration_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : string_theory_vibrationMint st amt val = some st') :
    st'.totalSupply <= string_theory_vibrationMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold string_theory_vibrationMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem string_theory_vibration_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : string_theory_vibrationMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold string_theory_vibrationMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
