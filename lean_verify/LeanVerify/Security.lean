import LeanVerify.Invariants
namespace LeanVerify
theorem nemesis_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nemesis_lensMint st amt val = none := by
  simp [nemesis_lensMint, hLock]

theorem nemesis_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nemesis_lensUnitCostWei) : nemesis_lensMint st amt val = none := by
  unfold nemesis_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem nemesis_lens_zero_owner_rejected (st : ContractState) :
    nemesis_lensAcceptOwner st 0 = none := by
  simp [nemesis_lensAcceptOwner]
end LeanVerify
