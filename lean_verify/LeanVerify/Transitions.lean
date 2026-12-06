import LeanVerify.State
namespace LeanVerify
def equus_high_throughput_sequencerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * equus_high_throughput_sequencerUnitCostWei then none
  else if st.totalSupply + amount > equus_high_throughput_sequencerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def equus_high_throughput_sequencerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
