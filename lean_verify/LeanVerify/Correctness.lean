import LeanVerify.Security
namespace LeanVerify
theorem solar_orbiter_perihelion_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : solar_orbiter_perihelionMint st amt val = some st') :
    st'.totalSupply <= solar_orbiter_perihelionMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold solar_orbiter_perihelionMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem solar_orbiter_perihelion_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : solar_orbiter_perihelionMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold solar_orbiter_perihelionMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
