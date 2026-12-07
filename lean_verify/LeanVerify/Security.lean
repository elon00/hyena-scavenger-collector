import LeanVerify.Invariants
namespace LeanVerify
theorem hyena_scavenger_collector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyena_scavenger_collectorMint st amt val = none := by
  simp [hyena_scavenger_collectorMint, hLock]

theorem hyena_scavenger_collector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyena_scavenger_collectorUnitCostWei) : hyena_scavenger_collectorMint st amt val = none := by
  unfold hyena_scavenger_collectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyena_scavenger_collector_zero_owner_rejected (st : ContractState) :
    hyena_scavenger_collectorAcceptOwner st 0 = none := by
  simp [hyena_scavenger_collectorAcceptOwner]
end LeanVerify
