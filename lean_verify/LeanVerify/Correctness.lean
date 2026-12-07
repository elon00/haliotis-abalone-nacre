import LeanVerify.Security
namespace LeanVerify
theorem haliotis_abalone_nacre_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : haliotis_abalone_nacreMint st amt val = some st') :
    st'.totalSupply <= haliotis_abalone_nacreMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold haliotis_abalone_nacreMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem haliotis_abalone_nacre_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : haliotis_abalone_nacreMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold haliotis_abalone_nacreMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
