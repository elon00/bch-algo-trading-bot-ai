import LeanVerify.Invariants
namespace LeanVerify
theorem bch_algo_trading_bot_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_algo_trading_bot_aiMint st amt val = none := by
  simp [bch_algo_trading_bot_aiMint, hLock]

theorem bch_algo_trading_bot_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_algo_trading_bot_aiUnitCostWei) : bch_algo_trading_bot_aiMint st amt val = none := by
  unfold bch_algo_trading_bot_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_algo_trading_bot_ai_zero_owner_rejected (st : ContractState) :
    bch_algo_trading_bot_aiAcceptOwner st 0 = none := by
  simp [bch_algo_trading_bot_aiAcceptOwner]
end LeanVerify
