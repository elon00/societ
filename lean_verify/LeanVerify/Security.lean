import LeanVerify.Invariants
namespace LeanVerify
theorem societ_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : societMint st amt val = none := by
  simp [societMint, hLock]

theorem societ_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * societUnitCostWei) : societMint st amt val = none := by
  unfold societMint
  simp [Nat.not_le_of_lt hUnder]

theorem societ_zero_owner_rejected (st : ContractState) :
    societAcceptOwner st 0 = none := by
  simp [societAcceptOwner]
end LeanVerify
