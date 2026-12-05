import LeanVerify.Invariants
namespace LeanVerify
theorem devgate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : devgate_runMint st amt val = none := by
  simp [devgate_runMint, hLock]

theorem devgate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * devgate_runUnitCostWei) : devgate_runMint st amt val = none := by
  unfold devgate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem devgate_run_zero_owner_rejected (st : ContractState) :
    devgate_runAcceptOwner st 0 = none := by
  simp [devgate_runAcceptOwner]
end LeanVerify
