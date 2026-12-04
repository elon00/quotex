import LeanVerify.Invariants
namespace LeanVerify
theorem quotex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quotexMint st amt val = none := by
  simp [quotexMint, hLock]

theorem quotex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quotexUnitCostWei) : quotexMint st amt val = none := by
  unfold quotexMint
  simp [Nat.not_le_of_lt hUnder]

theorem quotex_zero_owner_rejected (st : ContractState) :
    quotexAcceptOwner st 0 = none := by
  simp [quotexAcceptOwner]
end LeanVerify
