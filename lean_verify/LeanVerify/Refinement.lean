import LeanVerify.Correctness
namespace LeanVerify
def bch_algo_trading_bot_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_algo_trading_bot_aiMint bch_algo_trading_bot_aiInit 2 (2 * bch_algo_trading_bot_aiUnitCostWei)).isSome = true := by decide
example : bch_algo_trading_bot_aiMint { bch_algo_trading_bot_aiInit with locked := 2 } 1 bch_algo_trading_bot_aiUnitCostWei = none := by decide
example : bch_algo_trading_bot_aiAcceptOwner bch_algo_trading_bot_aiInit 0 = none := by decide
end LeanVerify
