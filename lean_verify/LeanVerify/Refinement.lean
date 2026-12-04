import LeanVerify.Correctness
namespace LeanVerify
def crestzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crestzMint crestzInit 2 (2 * crestzUnitCostWei)).isSome = true := by decide
example : crestzMint { crestzInit with locked := 2 } 1 crestzUnitCostWei = none := by decide
example : crestzAcceptOwner crestzInit 0 = none := by decide
end LeanVerify
