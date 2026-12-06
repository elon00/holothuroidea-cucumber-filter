-- Grounded in holothuroidea-cucumber-filter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def holothuroidea_cucumber_filterUnitCostWei : Nat := 100000
def holothuroidea_cucumber_filterMaxCap : Nat := 10000
def holothuroidea_cucumber_filterDecimals : Nat := 18
inductive HolothuroideaCucumberFilterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
