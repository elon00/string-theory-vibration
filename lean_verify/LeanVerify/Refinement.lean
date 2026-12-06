import LeanVerify.Correctness
namespace LeanVerify
def string_theory_vibrationInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (string_theory_vibrationMint string_theory_vibrationInit 2 (2 * string_theory_vibrationUnitCostWei)).isSome = true := by decide
example : string_theory_vibrationMint { string_theory_vibrationInit with locked := 2 } 1 string_theory_vibrationUnitCostWei = none := by decide
example : string_theory_vibrationAcceptOwner string_theory_vibrationInit 0 = none := by decide
end LeanVerify
