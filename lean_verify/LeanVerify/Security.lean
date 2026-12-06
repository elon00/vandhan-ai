import LeanVerify.Invariants
namespace LeanVerify
theorem vandhan_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : vandhan_aiExecute st n c sig = none := by
  simp [vandhan_aiExecute, hP]

theorem vandhan_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    vandhan_aiExecute st n c false = none := by
  simp [vandhan_aiExecute]

theorem vandhan_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : vandhan_aiExecute st n c sig = none := by
  unfold vandhan_aiExecute
  rw [hSeen]
  simp
end LeanVerify
