import LeanVerify.Correctness
namespace LeanVerify
def gossips_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gossips_runMint gossips_runInit 2 (2 * gossips_runUnitCostWei)).isSome = true := by decide
example : gossips_runMint { gossips_runInit with locked := 2 } 1 gossips_runUnitCostWei = none := by decide
example : gossips_runAcceptOwner gossips_runInit 0 = none := by decide
end LeanVerify
