-- Grounded in transformers-ai (contracts/AllSparkEnergyVault.sol, src/main.rs, src/transformers_morphic_service.py, tests/reality_check_harness.py)
namespace LeanVerify
def transformers_aiUnitCostWei : Nat := 100000
def transformers_aiMaxCap : Nat := 10000
def transformers_aiDecimals : Nat := 9
inductive TransformersAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
