import LeanVerify.Transitions
namespace LeanVerify
def al_zahrawi_aiCurvePrice (supply : Nat) : Nat :=
  al_zahrawi_aiInitialPrice + al_zahrawi_aiSlope * supply
end LeanVerify
