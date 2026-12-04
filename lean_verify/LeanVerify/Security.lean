import LeanVerify.Invariants
namespace LeanVerify
theorem chronos_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chronosMint st amt val = none := by
  simp [chronosMint, hLock]

theorem chronos_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chronosUnitCostWei) : chronosMint st amt val = none := by
  unfold chronosMint
  simp [Nat.not_le_of_lt hUnder]

theorem chronos_zero_owner_rejected (st : ContractState) :
    chronosAcceptOwner st 0 = none := by
  simp [chronosAcceptOwner]
end LeanVerify
