import LeanVerify.Invariants
namespace LeanVerify
theorem neptune_tide_balancer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : neptune_tide_balancerMint st amt val = none := by
  simp [neptune_tide_balancerMint, hLock]

theorem neptune_tide_balancer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * neptune_tide_balancerUnitCostWei) : neptune_tide_balancerMint st amt val = none := by
  unfold neptune_tide_balancerMint
  simp [Nat.not_le_of_lt hUnder]

theorem neptune_tide_balancer_zero_owner_rejected (st : ContractState) :
    neptune_tide_balancerAcceptOwner st 0 = none := by
  simp [neptune_tide_balancerAcceptOwner]
end LeanVerify
