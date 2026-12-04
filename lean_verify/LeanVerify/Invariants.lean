import LeanVerify.Transitions
namespace LeanVerify
def rocktxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rocktxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
