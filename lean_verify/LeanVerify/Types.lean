-- Grounded in cacatua-loud-alerter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cacatua_loud_alerterUnitCostWei : Nat := 100000
def cacatua_loud_alerterMaxCap : Nat := 10000
def cacatua_loud_alerterDecimals : Nat := 18
inductive CacatuaLoudAlerterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
