import LeanVerify.Transitions
namespace LeanVerify
def armadillo_cryptic_vaultSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= armadillo_cryptic_vaultMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
