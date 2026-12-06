-- Grounded in solar-orbiter-perihelion (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solar_orbiter_perihelionUnitCostWei : Nat := 100000
def solar_orbiter_perihelionMaxCap : Nat := 10000
def solar_orbiter_perihelionDecimals : Nat := 18
inductive SolarOrbiterPerihelionErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
