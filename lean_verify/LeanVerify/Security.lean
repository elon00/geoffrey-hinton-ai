import LeanVerify.Invariants
namespace LeanVerify
theorem geoffrey_hinton_ai_curve_price_nonzero (supply : Nat) :
    geoffrey_hinton_aiCurvePrice supply > 0 := by
  unfold geoffrey_hinton_aiCurvePrice geoffrey_hinton_aiInitialPrice
  omega

theorem geoffrey_hinton_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : geoffrey_hinton_aiDisburse st caller amt = none := by
  simp [geoffrey_hinton_aiDisburse, hAuth]

theorem geoffrey_hinton_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : geoffrey_hinton_aiDisburse st caller amt = none := by
  unfold geoffrey_hinton_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
