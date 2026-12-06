import LeanVerify.State
namespace LeanVerify
def solar_orbiter_perihelionMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * solar_orbiter_perihelionUnitCostWei then none
  else if st.totalSupply + amount > solar_orbiter_perihelionMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def solar_orbiter_perihelionAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
