import LeanVerify.Correctness
namespace LeanVerify
def solar_orbiter_perihelionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solar_orbiter_perihelionMint solar_orbiter_perihelionInit 2 (2 * solar_orbiter_perihelionUnitCostWei)).isSome = true := by decide
example : solar_orbiter_perihelionMint { solar_orbiter_perihelionInit with locked := 2 } 1 solar_orbiter_perihelionUnitCostWei = none := by decide
example : solar_orbiter_perihelionAcceptOwner solar_orbiter_perihelionInit 0 = none := by decide
end LeanVerify
