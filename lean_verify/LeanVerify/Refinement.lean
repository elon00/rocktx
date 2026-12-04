import LeanVerify.Correctness
namespace LeanVerify
def rocktxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rocktxMint rocktxInit 2 (2 * rocktxUnitCostWei)).isSome = true := by decide
example : rocktxMint { rocktxInit with locked := 2 } 1 rocktxUnitCostWei = none := by decide
example : rocktxAcceptOwner rocktxInit 0 = none := by decide
end LeanVerify
