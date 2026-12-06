import LeanVerify.Correctness
namespace LeanVerify
def veris_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veris_lensMint veris_lensInit 2 (2 * veris_lensUnitCostWei)).isSome = true := by decide
example : veris_lensMint { veris_lensInit with locked := 2 } 1 veris_lensUnitCostWei = none := by decide
example : veris_lensAcceptOwner veris_lensInit 0 = none := by decide
end LeanVerify
