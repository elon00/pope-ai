import LeanVerify.Invariants
namespace LeanVerify
theorem pope_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pope_aiMint st amt val = none := by
  simp [pope_aiMint, hLock]

theorem pope_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pope_aiUnitCostWei) : pope_aiMint st amt val = none := by
  unfold pope_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem pope_ai_zero_owner_rejected (st : ContractState) :
    pope_aiAcceptOwner st 0 = none := by
  simp [pope_aiAcceptOwner]
end LeanVerify
