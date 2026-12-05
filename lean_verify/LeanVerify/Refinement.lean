import LeanVerify.Correctness
namespace LeanVerify
def fractionx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fractionx_lensMint fractionx_lensInit 2 (2 * fractionx_lensUnitCostWei)).isSome = true := by decide
example : fractionx_lensMint { fractionx_lensInit with locked := 2 } 1 fractionx_lensUnitCostWei = none := by decide
example : fractionx_lensAcceptOwner fractionx_lensInit 0 = none := by decide
end LeanVerify
