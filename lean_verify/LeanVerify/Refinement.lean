import LeanVerify.Correctness
namespace LeanVerify
def quotexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quotexMint quotexInit 2 (2 * quotexUnitCostWei)).isSome = true := by decide
example : quotexMint { quotexInit with locked := 2 } 1 quotexUnitCostWei = none := by decide
example : quotexAcceptOwner quotexInit 0 = none := by decide
end LeanVerify
