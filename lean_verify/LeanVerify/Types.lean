-- Grounded in qmoosa-derivatives-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_derivatives_testsUnitCostWei : Nat := 100000
def qmoosa_derivatives_testsMaxCap : Nat := 10000
def qmoosa_derivatives_testsDecimals : Nat := 18
inductive QmoosaDerivativesTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
