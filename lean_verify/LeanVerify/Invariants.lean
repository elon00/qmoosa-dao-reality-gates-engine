import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_reality_gates_engineSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_reality_gates_engineMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
