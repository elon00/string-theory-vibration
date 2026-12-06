import LeanVerify.Invariants
namespace LeanVerify
theorem string_theory_vibration_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : string_theory_vibrationMint st amt val = none := by
  simp [string_theory_vibrationMint, hLock]

theorem string_theory_vibration_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * string_theory_vibrationUnitCostWei) : string_theory_vibrationMint st amt val = none := by
  unfold string_theory_vibrationMint
  simp [Nat.not_le_of_lt hUnder]

theorem string_theory_vibration_zero_owner_rejected (st : ContractState) :
    string_theory_vibrationAcceptOwner st 0 = none := by
  simp [string_theory_vibrationAcceptOwner]
end LeanVerify
