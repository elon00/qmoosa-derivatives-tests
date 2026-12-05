import LeanVerify.Security
namespace LeanVerify
theorem qmoosa_derivatives_tests_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : qmoosa_derivatives_testsMint st amt val = some st') :
    st'.totalSupply <= qmoosa_derivatives_testsMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold qmoosa_derivatives_testsMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem qmoosa_derivatives_tests_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : qmoosa_derivatives_testsMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold qmoosa_derivatives_testsMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
