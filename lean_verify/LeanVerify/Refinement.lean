import LeanVerify.Correctness
namespace LeanVerify
def devgate_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (devgate_runMint devgate_runInit 2 (2 * devgate_runUnitCostWei)).isSome = true := by decide
example : devgate_runMint { devgate_runInit with locked := 2 } 1 devgate_runUnitCostWei = none := by decide
example : devgate_runAcceptOwner devgate_runInit 0 = none := by decide
end LeanVerify
