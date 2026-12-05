import LeanVerify.Invariants
namespace LeanVerify
theorem meshgate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meshgate_lensMint st amt val = none := by
  simp [meshgate_lensMint, hLock]

theorem meshgate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meshgate_lensUnitCostWei) : meshgate_lensMint st amt val = none := by
  unfold meshgate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem meshgate_lens_zero_owner_rejected (st : ContractState) :
    meshgate_lensAcceptOwner st 0 = none := by
  simp [meshgate_lensAcceptOwner]
end LeanVerify
