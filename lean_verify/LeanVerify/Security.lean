import LeanVerify.Invariants
namespace LeanVerify
theorem solar_orbiter_perihelion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solar_orbiter_perihelionMint st amt val = none := by
  simp [solar_orbiter_perihelionMint, hLock]

theorem solar_orbiter_perihelion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solar_orbiter_perihelionUnitCostWei) : solar_orbiter_perihelionMint st amt val = none := by
  unfold solar_orbiter_perihelionMint
  simp [Nat.not_le_of_lt hUnder]

theorem solar_orbiter_perihelion_zero_owner_rejected (st : ContractState) :
    solar_orbiter_perihelionAcceptOwner st 0 = none := by
  simp [solar_orbiter_perihelionAcceptOwner]
end LeanVerify
