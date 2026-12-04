-- Grounded in breath (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def breathUnitCostWei : Nat := 1
def breathMaxCap : Nat := 10000
def breathDecimals : Nat := 9
inductive BreathErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
