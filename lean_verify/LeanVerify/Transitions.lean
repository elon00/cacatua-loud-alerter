import LeanVerify.State
namespace LeanVerify
def cacatua_loud_alerterMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * cacatua_loud_alerterUnitCostWei then none
  else if st.totalSupply + amount > cacatua_loud_alerterMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def cacatua_loud_alerterAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
