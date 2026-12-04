import LeanVerify.Invariants
namespace LeanVerify
theorem crestz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crestzMint st amt val = none := by
  simp [crestzMint, hLock]

theorem crestz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crestzUnitCostWei) : crestzMint st amt val = none := by
  unfold crestzMint
  simp [Nat.not_le_of_lt hUnder]

theorem crestz_zero_owner_rejected (st : ContractState) :
    crestzAcceptOwner st 0 = none := by
  simp [crestzAcceptOwner]
end LeanVerify
