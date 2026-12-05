import LeanVerify.Invariants
namespace LeanVerify
theorem eigenmesh_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eigenmesh_lensMint st amt val = none := by
  simp [eigenmesh_lensMint, hLock]

theorem eigenmesh_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eigenmesh_lensUnitCostWei) : eigenmesh_lensMint st amt val = none := by
  unfold eigenmesh_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem eigenmesh_lens_zero_owner_rejected (st : ContractState) :
    eigenmesh_lensAcceptOwner st 0 = none := by
  simp [eigenmesh_lensAcceptOwner]
end LeanVerify
