import LeanVerify.Transitions
namespace LeanVerify
def vandhan_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= vandhan_aiQuotaCap
end LeanVerify
