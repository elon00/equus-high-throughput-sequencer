import LeanVerify.Transitions
namespace LeanVerify
def equus_high_throughput_sequencerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= equus_high_throughput_sequencerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
