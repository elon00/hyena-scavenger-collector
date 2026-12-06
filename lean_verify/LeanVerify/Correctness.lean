import LeanVerify.Security
namespace LeanVerify
theorem hyena_scavenger_collector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hyena_scavenger_collectorMint st amt val = some st') :
    st'.totalSupply <= hyena_scavenger_collectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hyena_scavenger_collectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hyena_scavenger_collector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hyena_scavenger_collectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hyena_scavenger_collectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
