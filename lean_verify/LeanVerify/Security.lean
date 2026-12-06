import LeanVerify.Invariants
namespace LeanVerify
theorem nicolaus_copernicus_ai_curve_price_nonzero (supply : Nat) :
    nicolaus_copernicus_aiCurvePrice supply > 0 := by
  unfold nicolaus_copernicus_aiCurvePrice nicolaus_copernicus_aiInitialPrice
  omega

theorem nicolaus_copernicus_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : nicolaus_copernicus_aiDisburse st caller amt = none := by
  simp [nicolaus_copernicus_aiDisburse, hAuth]

theorem nicolaus_copernicus_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : nicolaus_copernicus_aiDisburse st caller amt = none := by
  unfold nicolaus_copernicus_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
