-- Grounded in haliotis-abalone-nacre (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def haliotis_abalone_nacreUnitCostWei : Nat := 100000
def haliotis_abalone_nacreMaxCap : Nat := 10000
def haliotis_abalone_nacreDecimals : Nat := 18
inductive HaliotisAbaloneNacreErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
