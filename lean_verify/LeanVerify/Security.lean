import LeanVerify.Invariants
namespace LeanVerify
theorem veris_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veris_lensMint st amt val = none := by
  simp [veris_lensMint, hLock]

theorem veris_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veris_lensUnitCostWei) : veris_lensMint st amt val = none := by
  unfold veris_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem veris_lens_zero_owner_rejected (st : ContractState) :
    veris_lensAcceptOwner st 0 = none := by
  simp [veris_lensAcceptOwner]
end LeanVerify
