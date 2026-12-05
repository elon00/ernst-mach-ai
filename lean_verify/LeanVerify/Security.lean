import LeanVerify.Invariants
namespace LeanVerify
theorem ernst_mach_ai_curve_price_nonzero (supply : Nat) :
    ernst_mach_aiCurvePrice supply > 0 := by
  unfold ernst_mach_aiCurvePrice ernst_mach_aiInitialPrice
  omega

theorem ernst_mach_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : ernst_mach_aiDisburse st caller amt = none := by
  simp [ernst_mach_aiDisburse, hAuth]

theorem ernst_mach_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : ernst_mach_aiDisburse st caller amt = none := by
  unfold ernst_mach_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
