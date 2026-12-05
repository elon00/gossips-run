import LeanVerify.Invariants
namespace LeanVerify
theorem gossips_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gossips_runMint st amt val = none := by
  simp [gossips_runMint, hLock]

theorem gossips_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gossips_runUnitCostWei) : gossips_runMint st amt val = none := by
  unfold gossips_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem gossips_run_zero_owner_rejected (st : ContractState) :
    gossips_runAcceptOwner st 0 = none := by
  simp [gossips_runAcceptOwner]
end LeanVerify
