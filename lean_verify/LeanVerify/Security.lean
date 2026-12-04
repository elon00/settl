import LeanVerify.Invariants
namespace LeanVerify
theorem settl_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : settlMint st amt val = none := by
  simp [settlMint, hLock]

theorem settl_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * settlUnitCostWei) : settlMint st amt val = none := by
  unfold settlMint
  simp [Nat.not_le_of_lt hUnder]

theorem settl_zero_owner_rejected (st : ContractState) :
    settlAcceptOwner st 0 = none := by
  simp [settlAcceptOwner]
end LeanVerify
