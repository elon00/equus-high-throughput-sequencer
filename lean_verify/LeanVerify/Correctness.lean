import LeanVerify.Security
namespace LeanVerify
theorem equus_high_throughput_sequencer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : equus_high_throughput_sequencerMint st amt val = some st') :
    st'.totalSupply <= equus_high_throughput_sequencerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold equus_high_throughput_sequencerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem equus_high_throughput_sequencer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : equus_high_throughput_sequencerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold equus_high_throughput_sequencerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
