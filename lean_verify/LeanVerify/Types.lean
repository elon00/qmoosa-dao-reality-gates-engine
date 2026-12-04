-- Grounded in qmoosa-dao-reality-gates-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_reality_gates_engineUnitCostWei : Nat := 100000
def qmoosa_dao_reality_gates_engineMaxCap : Nat := 10000
def qmoosa_dao_reality_gates_engineDecimals : Nat := 18
inductive QmoosaDaoRealityGatesEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
