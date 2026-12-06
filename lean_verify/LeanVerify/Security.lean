import LeanVerify.Invariants
namespace LeanVerify
theorem z3proof_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : z3proof_lensMint st amt val = none := by
  simp [z3proof_lensMint, hLock]

theorem z3proof_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * z3proof_lensUnitCostWei) : z3proof_lensMint st amt val = none := by
  unfold z3proof_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem z3proof_lens_zero_owner_rejected (st : ContractState) :
    z3proof_lensAcceptOwner st 0 = none := by
  simp [z3proof_lensAcceptOwner]
end LeanVerify
