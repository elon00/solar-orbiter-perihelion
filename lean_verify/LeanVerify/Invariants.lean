import LeanVerify.Transitions
namespace LeanVerify
def solar_orbiter_perihelionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solar_orbiter_perihelionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
