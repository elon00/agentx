-- Grounded in agentx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def agentxUnitCostWei : Nat := 1
def agentxMaxCap : Nat := 10000
def agentxDecimals : Nat := 9
inductive AgentxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
