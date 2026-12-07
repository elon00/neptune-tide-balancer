import LeanVerify.Transitions
namespace LeanVerify
def neptune_tide_balancerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= neptune_tide_balancerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
