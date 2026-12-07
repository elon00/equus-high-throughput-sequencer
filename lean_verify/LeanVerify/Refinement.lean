import LeanVerify.Correctness
namespace LeanVerify
def equus_high_throughput_sequencerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (equus_high_throughput_sequencerMint equus_high_throughput_sequencerInit 2 (2 * equus_high_throughput_sequencerUnitCostWei)).isSome = true := by decide
example : equus_high_throughput_sequencerMint { equus_high_throughput_sequencerInit with locked := 2 } 1 equus_high_throughput_sequencerUnitCostWei = none := by decide
example : equus_high_throughput_sequencerAcceptOwner equus_high_throughput_sequencerInit 0 = none := by decide
end LeanVerify
