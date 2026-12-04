import LeanVerify.Invariants
namespace LeanVerify
theorem humx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : humxMint st amt val = none := by
  simp [humxMint, hLock]

theorem humx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * humxUnitCostWei) : humxMint st amt val = none := by
  unfold humxMint
  simp [Nat.not_le_of_lt hUnder]

theorem humx_zero_owner_rejected (st : ContractState) :
    humxAcceptOwner st 0 = none := by
  simp [humxAcceptOwner]
end LeanVerify
