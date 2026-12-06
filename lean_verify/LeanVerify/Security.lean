import LeanVerify.Invariants
namespace LeanVerify
theorem cacatua_loud_alerter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cacatua_loud_alerterMint st amt val = none := by
  simp [cacatua_loud_alerterMint, hLock]

theorem cacatua_loud_alerter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cacatua_loud_alerterUnitCostWei) : cacatua_loud_alerterMint st amt val = none := by
  unfold cacatua_loud_alerterMint
  simp [Nat.not_le_of_lt hUnder]

theorem cacatua_loud_alerter_zero_owner_rejected (st : ContractState) :
    cacatua_loud_alerterAcceptOwner st 0 = none := by
  simp [cacatua_loud_alerterAcceptOwner]
end LeanVerify
