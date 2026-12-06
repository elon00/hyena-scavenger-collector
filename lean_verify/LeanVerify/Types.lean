-- Grounded in hyena-scavenger-collector (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyena_scavenger_collectorUnitCostWei : Nat := 100000
def hyena_scavenger_collectorMaxCap : Nat := 10000
def hyena_scavenger_collectorDecimals : Nat := 18
inductive HyenaScavengerCollectorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
