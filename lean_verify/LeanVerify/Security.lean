import LeanVerify.Invariants
namespace LeanVerify
theorem strata_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strataMint st amt val = none := by
  simp [strataMint, hLock]

theorem strata_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strataUnitCostWei) : strataMint st amt val = none := by
  unfold strataMint
  simp [Nat.not_le_of_lt hUnder]

theorem strata_zero_owner_rejected (st : ContractState) :
    strataAcceptOwner st 0 = none := by
  simp [strataAcceptOwner]
end LeanVerify
