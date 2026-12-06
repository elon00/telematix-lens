import LeanVerify.Invariants
namespace LeanVerify
theorem telematix_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : telematix_lensMint st amt val = none := by
  simp [telematix_lensMint, hLock]

theorem telematix_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * telematix_lensUnitCostWei) : telematix_lensMint st amt val = none := by
  unfold telematix_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem telematix_lens_zero_owner_rejected (st : ContractState) :
    telematix_lensAcceptOwner st 0 = none := by
  simp [telematix_lensAcceptOwner]
end LeanVerify
