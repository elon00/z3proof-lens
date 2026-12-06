import LeanVerify.Correctness
namespace LeanVerify
def z3proof_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (z3proof_lensMint z3proof_lensInit 2 (2 * z3proof_lensUnitCostWei)).isSome = true := by decide
example : z3proof_lensMint { z3proof_lensInit with locked := 2 } 1 z3proof_lensUnitCostWei = none := by decide
example : z3proof_lensAcceptOwner z3proof_lensInit 0 = none := by decide
end LeanVerify
