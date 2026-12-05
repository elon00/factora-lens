import LeanVerify.Correctness
namespace LeanVerify
def factora_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (factora_lensMint factora_lensInit 2 (2 * factora_lensUnitCostWei)).isSome = true := by decide
example : factora_lensMint { factora_lensInit with locked := 2 } 1 factora_lensUnitCostWei = none := by decide
example : factora_lensAcceptOwner factora_lensInit 0 = none := by decide
end LeanVerify
