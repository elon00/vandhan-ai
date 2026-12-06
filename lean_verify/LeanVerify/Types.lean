-- Grounded in vandhan-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def vandhan_aiQuotaCap : Nat := 10000
def vandhan_aiEpochUnit : Nat := 100000
inductive VandhanAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
