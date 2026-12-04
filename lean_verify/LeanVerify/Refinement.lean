import LeanVerify.Correctness
namespace LeanVerify
def chronosInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chronosMint chronosInit 2 (2 * chronosUnitCostWei)).isSome = true := by decide
example : chronosMint { chronosInit with locked := 2 } 1 chronosUnitCostWei = none := by decide
example : chronosAcceptOwner chronosInit 0 = none := by decide
end LeanVerify
