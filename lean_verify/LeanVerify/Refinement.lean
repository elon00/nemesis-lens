import LeanVerify.Correctness
namespace LeanVerify
def nemesis_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nemesis_lensMint nemesis_lensInit 2 (2 * nemesis_lensUnitCostWei)).isSome = true := by decide
example : nemesis_lensMint { nemesis_lensInit with locked := 2 } 1 nemesis_lensUnitCostWei = none := by decide
example : nemesis_lensAcceptOwner nemesis_lensInit 0 = none := by decide
end LeanVerify
