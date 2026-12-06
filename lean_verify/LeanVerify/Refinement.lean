import LeanVerify.Correctness
namespace LeanVerify
def haliotis_abalone_nacreInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (haliotis_abalone_nacreMint haliotis_abalone_nacreInit 2 (2 * haliotis_abalone_nacreUnitCostWei)).isSome = true := by decide
example : haliotis_abalone_nacreMint { haliotis_abalone_nacreInit with locked := 2 } 1 haliotis_abalone_nacreUnitCostWei = none := by decide
example : haliotis_abalone_nacreAcceptOwner haliotis_abalone_nacreInit 0 = none := by decide
end LeanVerify
