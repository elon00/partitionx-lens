import LeanVerify.Invariants
namespace LeanVerify
theorem partitionx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : partitionx_lensMint st amt val = none := by
  simp [partitionx_lensMint, hLock]

theorem partitionx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * partitionx_lensUnitCostWei) : partitionx_lensMint st amt val = none := by
  unfold partitionx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem partitionx_lens_zero_owner_rejected (st : ContractState) :
    partitionx_lensAcceptOwner st 0 = none := by
  simp [partitionx_lensAcceptOwner]
end LeanVerify
