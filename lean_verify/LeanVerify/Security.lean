import LeanVerify.Invariants
namespace LeanVerify
theorem transformers_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : transformers_aiMint st amt val = none := by
  simp [transformers_aiMint, hLock]

theorem transformers_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * transformers_aiUnitCostWei) : transformers_aiMint st amt val = none := by
  unfold transformers_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem transformers_ai_zero_owner_rejected (st : ContractState) :
    transformers_aiAcceptOwner st 0 = none := by
  simp [transformers_aiAcceptOwner]
end LeanVerify
