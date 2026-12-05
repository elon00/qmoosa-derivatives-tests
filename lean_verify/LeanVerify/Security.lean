import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_derivatives_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_derivatives_testsMint st amt val = none := by
  simp [qmoosa_derivatives_testsMint, hLock]

theorem qmoosa_derivatives_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_derivatives_testsUnitCostWei) : qmoosa_derivatives_testsMint st amt val = none := by
  unfold qmoosa_derivatives_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_derivatives_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_derivatives_testsAcceptOwner st 0 = none := by
  simp [qmoosa_derivatives_testsAcceptOwner]
end LeanVerify
