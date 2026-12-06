-- Grounded in string-theory-vibration (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def string_theory_vibrationUnitCostWei : Nat := 100000
def string_theory_vibrationMaxCap : Nat := 10000
def string_theory_vibrationDecimals : Nat := 18
inductive StringTheoryVibrationErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
