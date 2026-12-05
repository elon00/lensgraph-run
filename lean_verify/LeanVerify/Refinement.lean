import LeanVerify.Correctness
namespace LeanVerify
def lensgraph_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lensgraph_runMint lensgraph_runInit 2 (2 * lensgraph_runUnitCostWei)).isSome = true := by decide
example : lensgraph_runMint { lensgraph_runInit with locked := 2 } 1 lensgraph_runUnitCostWei = none := by decide
example : lensgraph_runAcceptOwner lensgraph_runInit 0 = none := by decide
end LeanVerify
