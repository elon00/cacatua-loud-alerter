import LeanVerify.Transitions
namespace LeanVerify
def cacatua_loud_alerterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cacatua_loud_alerterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
