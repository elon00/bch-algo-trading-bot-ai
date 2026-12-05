-- Grounded in bch-algo-trading-bot-ai (contracts/BCHBOTProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_algo_trading_bot_aiUnitCostWei : Nat := 100000
def bch_algo_trading_bot_aiMaxCap : Nat := 10000
def bch_algo_trading_bot_aiDecimals : Nat := 9
inductive BchAlgoTradingBotAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
