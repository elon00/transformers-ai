import LeanVerify.Correctness
namespace LeanVerify
def transformers_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (transformers_aiMint transformers_aiInit 2 (2 * transformers_aiUnitCostWei)).isSome = true := by decide
example : transformers_aiMint { transformers_aiInit with locked := 2 } 1 transformers_aiUnitCostWei = none := by decide
example : transformers_aiAcceptOwner transformers_aiInit 0 = none := by decide
end LeanVerify
