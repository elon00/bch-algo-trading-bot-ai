import LeanVerify.Transitions
namespace LeanVerify
def bch_algo_trading_bot_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_algo_trading_bot_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
