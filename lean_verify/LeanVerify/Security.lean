import LeanVerify.Invariants
namespace LeanVerify
theorem breath_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : breathMint st amt val = none := by
  simp [breathMint, hLock]

theorem breath_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * breathUnitCostWei) : breathMint st amt val = none := by
  unfold breathMint
  simp [Nat.not_le_of_lt hUnder]

theorem breath_zero_owner_rejected (st : ContractState) :
    breathAcceptOwner st 0 = none := by
  simp [breathAcceptOwner]
end LeanVerify
