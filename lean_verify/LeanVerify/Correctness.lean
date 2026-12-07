import LeanVerify.Security
namespace LeanVerify
theorem neptune_tide_balancer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : neptune_tide_balancerMint st amt val = some st') :
    st'.totalSupply <= neptune_tide_balancerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold neptune_tide_balancerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem neptune_tide_balancer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : neptune_tide_balancerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold neptune_tide_balancerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
