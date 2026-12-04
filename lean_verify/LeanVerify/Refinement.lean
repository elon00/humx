import LeanVerify.Correctness
namespace LeanVerify
def humxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (humxMint humxInit 2 (2 * humxUnitCostWei)).isSome = true := by decide
example : humxMint { humxInit with locked := 2 } 1 humxUnitCostWei = none := by decide
example : humxAcceptOwner humxInit 0 = none := by decide
end LeanVerify
