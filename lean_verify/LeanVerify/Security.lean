import LeanVerify.Invariants
namespace LeanVerify
theorem ipfsx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ipfsx_kitMint st amt val = none := by
  simp [ipfsx_kitMint, hLock]

theorem ipfsx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ipfsx_kitUnitCostWei) : ipfsx_kitMint st amt val = none := by
  unfold ipfsx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem ipfsx_kit_zero_owner_rejected (st : ContractState) :
    ipfsx_kitAcceptOwner st 0 = none := by
  simp [ipfsx_kitAcceptOwner]
end LeanVerify
