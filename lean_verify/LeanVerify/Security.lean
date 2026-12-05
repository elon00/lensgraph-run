import LeanVerify.Invariants
namespace LeanVerify
theorem lensgraph_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lensgraph_runMint st amt val = none := by
  simp [lensgraph_runMint, hLock]

theorem lensgraph_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lensgraph_runUnitCostWei) : lensgraph_runMint st amt val = none := by
  unfold lensgraph_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem lensgraph_run_zero_owner_rejected (st : ContractState) :
    lensgraph_runAcceptOwner st 0 = none := by
  simp [lensgraph_runAcceptOwner]
end LeanVerify
