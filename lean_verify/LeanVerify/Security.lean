import LeanVerify.Invariants
namespace LeanVerify
theorem agentx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : agentxMint st amt val = none := by
  simp [agentxMint, hLock]

theorem agentx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * agentxUnitCostWei) : agentxMint st amt val = none := by
  unfold agentxMint
  simp [Nat.not_le_of_lt hUnder]

theorem agentx_zero_owner_rejected (st : ContractState) :
    agentxAcceptOwner st 0 = none := by
  simp [agentxAcceptOwner]
end LeanVerify
