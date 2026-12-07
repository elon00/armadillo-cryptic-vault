import LeanVerify.Invariants
namespace LeanVerify
theorem armadillo_cryptic_vault_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : armadillo_cryptic_vaultMint st amt val = none := by
  simp [armadillo_cryptic_vaultMint, hLock]

theorem armadillo_cryptic_vault_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * armadillo_cryptic_vaultUnitCostWei) : armadillo_cryptic_vaultMint st amt val = none := by
  unfold armadillo_cryptic_vaultMint
  simp [Nat.not_le_of_lt hUnder]

theorem armadillo_cryptic_vault_zero_owner_rejected (st : ContractState) :
    armadillo_cryptic_vaultAcceptOwner st 0 = none := by
  simp [armadillo_cryptic_vaultAcceptOwner]
end LeanVerify
