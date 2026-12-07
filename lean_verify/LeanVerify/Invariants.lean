import LeanVerify.Transitions
namespace LeanVerify
def hyena_scavenger_collectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyena_scavenger_collectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
