import LeanVerify.Correctness
namespace LeanVerify
def hyena_scavenger_collectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyena_scavenger_collectorMint hyena_scavenger_collectorInit 2 (2 * hyena_scavenger_collectorUnitCostWei)).isSome = true := by decide
example : hyena_scavenger_collectorMint { hyena_scavenger_collectorInit with locked := 2 } 1 hyena_scavenger_collectorUnitCostWei = none := by decide
example : hyena_scavenger_collectorAcceptOwner hyena_scavenger_collectorInit 0 = none := by decide
end LeanVerify
