import LeanVerify.Invariants
namespace LeanVerify
theorem haliotis_abalone_nacre_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : haliotis_abalone_nacreMint st amt val = none := by
  simp [haliotis_abalone_nacreMint, hLock]

theorem haliotis_abalone_nacre_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * haliotis_abalone_nacreUnitCostWei) : haliotis_abalone_nacreMint st amt val = none := by
  unfold haliotis_abalone_nacreMint
  simp [Nat.not_le_of_lt hUnder]

theorem haliotis_abalone_nacre_zero_owner_rejected (st : ContractState) :
    haliotis_abalone_nacreAcceptOwner st 0 = none := by
  simp [haliotis_abalone_nacreAcceptOwner]
end LeanVerify
