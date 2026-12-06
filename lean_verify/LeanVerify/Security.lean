import LeanVerify.Invariants
namespace LeanVerify
theorem michael_smith_ai_curve_price_nonzero (supply : Nat) :
    michael_smith_aiCurvePrice supply > 0 := by
  unfold michael_smith_aiCurvePrice michael_smith_aiInitialPrice
  omega

theorem michael_smith_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : michael_smith_aiDisburse st caller amt = none := by
  simp [michael_smith_aiDisburse, hAuth]

theorem michael_smith_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : michael_smith_aiDisburse st caller amt = none := by
  unfold michael_smith_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
