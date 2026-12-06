import LeanVerify.Invariants
namespace LeanVerify
theorem holothuroidea_cucumber_filter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : holothuroidea_cucumber_filterMint st amt val = none := by
  simp [holothuroidea_cucumber_filterMint, hLock]

theorem holothuroidea_cucumber_filter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * holothuroidea_cucumber_filterUnitCostWei) : holothuroidea_cucumber_filterMint st amt val = none := by
  unfold holothuroidea_cucumber_filterMint
  simp [Nat.not_le_of_lt hUnder]

theorem holothuroidea_cucumber_filter_zero_owner_rejected (st : ContractState) :
    holothuroidea_cucumber_filterAcceptOwner st 0 = none := by
  simp [holothuroidea_cucumber_filterAcceptOwner]
end LeanVerify
