import LeanVerify.Transitions
namespace LeanVerify
def nemesis_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nemesis_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
