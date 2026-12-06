-- Grounded in pope-ai (contracts/LaunchpadToken.sol, src/main.rs, tests/reality_check_harness.py)
namespace LeanVerify
def pope_aiUnitCostWei : Nat := 1
def pope_aiMaxCap : Nat := 10000
def pope_aiDecimals : Nat := 9
inductive PopeAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
