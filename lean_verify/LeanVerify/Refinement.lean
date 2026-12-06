import LeanVerify.Correctness
namespace LeanVerify
def neptune_tide_balancerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (neptune_tide_balancerMint neptune_tide_balancerInit 2 (2 * neptune_tide_balancerUnitCostWei)).isSome = true := by decide
example : neptune_tide_balancerMint { neptune_tide_balancerInit with locked := 2 } 1 neptune_tide_balancerUnitCostWei = none := by decide
example : neptune_tide_balancerAcceptOwner neptune_tide_balancerInit 0 = none := by decide
end LeanVerify
