import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_reality_gates_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_reality_gates_engineMint st amt val = none := by
  simp [qmoosa_dao_reality_gates_engineMint, hLock]

theorem qmoosa_dao_reality_gates_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_reality_gates_engineUnitCostWei) : qmoosa_dao_reality_gates_engineMint st amt val = none := by
  unfold qmoosa_dao_reality_gates_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_reality_gates_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_reality_gates_engineAcceptOwner st 0 = none := by
  simp [qmoosa_dao_reality_gates_engineAcceptOwner]
end LeanVerify
