import LeanVerify.Invariants
namespace LeanVerify
theorem factora_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : factora_lensMint st amt val = none := by
  simp [factora_lensMint, hLock]

theorem factora_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * factora_lensUnitCostWei) : factora_lensMint st amt val = none := by
  unfold factora_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem factora_lens_zero_owner_rejected (st : ContractState) :
    factora_lensAcceptOwner st 0 = none := by
  simp [factora_lensAcceptOwner]
end LeanVerify
