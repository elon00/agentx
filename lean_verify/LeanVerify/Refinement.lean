import LeanVerify.Correctness
namespace LeanVerify
def agentxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (agentxMint agentxInit 2 (2 * agentxUnitCostWei)).isSome = true := by decide
example : agentxMint { agentxInit with locked := 2 } 1 agentxUnitCostWei = none := by decide
example : agentxAcceptOwner agentxInit 0 = none := by decide
end LeanVerify
