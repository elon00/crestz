import LeanVerify.Transitions
namespace LeanVerify
def crestzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crestzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
