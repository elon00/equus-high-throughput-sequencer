import LeanVerify.Invariants
namespace LeanVerify
theorem equus_high_throughput_sequencer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : equus_high_throughput_sequencerMint st amt val = none := by
  simp [equus_high_throughput_sequencerMint, hLock]

theorem equus_high_throughput_sequencer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * equus_high_throughput_sequencerUnitCostWei) : equus_high_throughput_sequencerMint st amt val = none := by
  unfold equus_high_throughput_sequencerMint
  simp [Nat.not_le_of_lt hUnder]

theorem equus_high_throughput_sequencer_zero_owner_rejected (st : ContractState) :
    equus_high_throughput_sequencerAcceptOwner st 0 = none := by
  simp [equus_high_throughput_sequencerAcceptOwner]
end LeanVerify
