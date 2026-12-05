-- Grounded in ipfsx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ipfsx_kitUnitCostWei : Nat := 100000
def ipfsx_kitMaxCap : Nat := 10000
def ipfsx_kitDecimals : Nat := 18
inductive IpfsxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
