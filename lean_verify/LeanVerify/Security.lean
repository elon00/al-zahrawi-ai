import LeanVerify.Invariants
namespace LeanVerify
theorem al_zahrawi_ai_curve_price_nonzero (supply : Nat) :
    al_zahrawi_aiCurvePrice supply > 0 := by
  unfold al_zahrawi_aiCurvePrice al_zahrawi_aiInitialPrice
  omega

theorem al_zahrawi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : al_zahrawi_aiDisburse st caller amt = none := by
  simp [al_zahrawi_aiDisburse, hAuth]

theorem al_zahrawi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : al_zahrawi_aiDisburse st caller amt = none := by
  unfold al_zahrawi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
