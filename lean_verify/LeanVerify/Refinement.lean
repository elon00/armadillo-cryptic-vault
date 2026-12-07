import LeanVerify.Correctness
namespace LeanVerify
def armadillo_cryptic_vaultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (armadillo_cryptic_vaultMint armadillo_cryptic_vaultInit 2 (2 * armadillo_cryptic_vaultUnitCostWei)).isSome = true := by decide
example : armadillo_cryptic_vaultMint { armadillo_cryptic_vaultInit with locked := 2 } 1 armadillo_cryptic_vaultUnitCostWei = none := by decide
example : armadillo_cryptic_vaultAcceptOwner armadillo_cryptic_vaultInit 0 = none := by decide
end LeanVerify
