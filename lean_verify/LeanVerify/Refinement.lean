import LeanVerify.Correctness
namespace LeanVerify
def telematix_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (telematix_lensMint telematix_lensInit 2 (2 * telematix_lensUnitCostWei)).isSome = true := by decide
example : telematix_lensMint { telematix_lensInit with locked := 2 } 1 telematix_lensUnitCostWei = none := by decide
example : telematix_lensAcceptOwner telematix_lensInit 0 = none := by decide
end LeanVerify
