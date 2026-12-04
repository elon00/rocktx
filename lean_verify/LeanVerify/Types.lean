-- Grounded in rocktx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rocktxUnitCostWei : Nat := 1
def rocktxMaxCap : Nat := 10000
def rocktxDecimals : Nat := 9
inductive RocktxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
