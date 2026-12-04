import LeanVerify.Invariants
namespace LeanVerify
theorem rocktx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rocktxMint st amt val = none := by
  simp [rocktxMint, hLock]

theorem rocktx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rocktxUnitCostWei) : rocktxMint st amt val = none := by
  unfold rocktxMint
  simp [Nat.not_le_of_lt hUnder]

theorem rocktx_zero_owner_rejected (st : ContractState) :
    rocktxAcceptOwner st 0 = none := by
  simp [rocktxAcceptOwner]
end LeanVerify
