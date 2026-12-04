import LeanVerify.Correctness
namespace LeanVerify
def warxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (warxMint warxInit 2 (2 * warxUnitCostWei)).isSome = true := by decide
example : warxMint { warxInit with locked := 2 } 1 warxUnitCostWei = none := by decide
example : warxAcceptOwner warxInit 0 = none := by decide
end LeanVerify
