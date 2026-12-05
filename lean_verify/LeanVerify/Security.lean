import LeanVerify.Invariants
namespace LeanVerify
theorem fractionx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fractionx_lensMint st amt val = none := by
  simp [fractionx_lensMint, hLock]

theorem fractionx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fractionx_lensUnitCostWei) : fractionx_lensMint st amt val = none := by
  unfold fractionx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem fractionx_lens_zero_owner_rejected (st : ContractState) :
    fractionx_lensAcceptOwner st 0 = none := by
  simp [fractionx_lensAcceptOwner]
end LeanVerify
