import LeanVerify.State
namespace LeanVerify
def haliotis_abalone_nacreMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * haliotis_abalone_nacreUnitCostWei then none
  else if st.totalSupply + amount > haliotis_abalone_nacreMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def haliotis_abalone_nacreAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
