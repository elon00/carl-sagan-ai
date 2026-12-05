import LeanVerify.Invariants
namespace LeanVerify
theorem carl_sagan_ai_curve_price_nonzero (supply : Nat) :
    carl_sagan_aiCurvePrice supply > 0 := by
  unfold carl_sagan_aiCurvePrice carl_sagan_aiInitialPrice
  omega

theorem carl_sagan_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : carl_sagan_aiDisburse st caller amt = none := by
  simp [carl_sagan_aiDisburse, hAuth]

theorem carl_sagan_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : carl_sagan_aiDisburse st caller amt = none := by
  unfold carl_sagan_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
