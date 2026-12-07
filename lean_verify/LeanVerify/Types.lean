-- Grounded in neptune-tide-balancer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def neptune_tide_balancerUnitCostWei : Nat := 100000
def neptune_tide_balancerMaxCap : Nat := 10000
def neptune_tide_balancerDecimals : Nat := 18
inductive NeptuneTideBalancerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
