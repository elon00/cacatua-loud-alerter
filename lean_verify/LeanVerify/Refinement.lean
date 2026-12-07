import LeanVerify.Correctness
namespace LeanVerify
def cacatua_loud_alerterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cacatua_loud_alerterMint cacatua_loud_alerterInit 2 (2 * cacatua_loud_alerterUnitCostWei)).isSome = true := by decide
example : cacatua_loud_alerterMint { cacatua_loud_alerterInit with locked := 2 } 1 cacatua_loud_alerterUnitCostWei = none := by decide
example : cacatua_loud_alerterAcceptOwner cacatua_loud_alerterInit 0 = none := by decide
end LeanVerify
