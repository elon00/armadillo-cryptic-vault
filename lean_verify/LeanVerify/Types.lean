-- Grounded in armadillo-cryptic-vault (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def armadillo_cryptic_vaultUnitCostWei : Nat := 100000
def armadillo_cryptic_vaultMaxCap : Nat := 10000
def armadillo_cryptic_vaultDecimals : Nat := 18
inductive ArmadilloCrypticVaultErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
