import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_derivatives_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_derivatives_testsMint qmoosa_derivatives_testsInit 2 (2 * qmoosa_derivatives_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_derivatives_testsMint { qmoosa_derivatives_testsInit with locked := 2 } 1 qmoosa_derivatives_testsUnitCostWei = none := by decide
example : qmoosa_derivatives_testsAcceptOwner qmoosa_derivatives_testsInit 0 = none := by decide
end LeanVerify
