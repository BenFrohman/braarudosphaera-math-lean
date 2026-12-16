/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

/-
  Braarudosphaera_math.lean
  Machine-checked pure mathematics from:
  "The Geometric, Crystallographic, and Hydrodynamic Blueprint of
   Braarudosphaera bigelowii" -- Benjamin Stanley Frohman (2026).
  Only the pure-math steps are verified here; no physical/biological claims.
-/
import Mathlib

/-!
# Braarudosphaera_math

Machine-checked Lean 4 module.
-/

open Real

namespace Braarudosphaera

/-- (a) Euler closure: a closed shell of pentagons, three per vertex, has 12 faces,
30 edges and 20 vertices. -/
theorem euler_closure (V E F : ℕ)
    (heuler : (V : ℤ) - E + F = 2) (hE : 2 * E = 5 * F) (hV : 3 * V = 5 * F) :
    F = 12 ∧ E = 30 ∧ V = 20 := by
  have hE' : (2 : ℤ) * E = 5 * F := by exact_mod_cast hE
  have hV' : (3 : ℤ) * V = 5 * F := by exact_mod_cast hV
  have hF : (F : ℤ) = 12 := by linarith
  have hF' : F = 12 := by exact_mod_cast hF
  subst hF'
  refine ⟨rfl, by omega, by omega⟩

/-- The golden ratio. -/
noncomputable def φ : ℝ := (1 + √5) / 2

/-- (b1) φ² = φ + 1. -/
theorem phi_sq : φ ^ 2 = φ + 1 := by
  have h : (√5) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  unfold φ; nlinarith [h]

/-- (b2) cos(π/5) = φ/2, i.e. cos 36° = φ/2. -/
theorem cos_pi_div_five_eq_phi_half : cos (π / 5) = φ / 2 := by
  rw [Real.cos_pi_div_five]; unfold φ; ring

/-- (c) A.3–A.4 algebra, general α: from the law-of-sines balance
sin θ / (sin α cos θ − cos α sin θ) = 1 / cos ψ derive
tan θ = sin α / (cos α + cos ψ).  Side conditions: the A.3 denominator,
cos ψ, cos θ and cos α + cos ψ are all nonzero. -/
theorem skew_algebra (α θ ψ : ℝ)
    (hD : sin α * cos θ - cos α * sin θ ≠ 0) (hψ : cos ψ ≠ 0)
    (hθ : cos θ ≠ 0) (hS : cos α + cos ψ ≠ 0)
    (h : sin θ / (sin α * cos θ - cos α * sin θ) = 1 / cos ψ) :
    tan θ = sin α / (cos α + cos ψ) := by
  rw [div_eq_div_iff hD hψ] at h
  rw [Real.tan_eq_sin_div_cos, div_eq_div_iff hθ hS]
  linarith

/-- (c') Specialisation to α = π/5 (36°), as in the paper (Formula A). -/
theorem skew_formula_A (θ ψ : ℝ)
    (hD : sin (π / 5) * cos θ - cos (π / 5) * sin θ ≠ 0) (hψ : cos ψ ≠ 0)
    (hθ : cos θ ≠ 0) (hS : cos (π / 5) + cos ψ ≠ 0)
    (h : sin θ / (sin (π / 5) * cos θ - cos (π / 5) * sin θ) = 1 / cos ψ) :
    tan θ = sin (π / 5) / (cos (π / 5) + cos ψ) :=
  skew_algebra _ _ _ hD hψ hθ hS h

/-- (d) Zero tilt: sin(π/5)/(cos(π/5)+1) = tan(π/10). -/
theorem zero_tilt_tan : sin (π / 5) / (cos (π / 5) + 1) = tan (π / 10) := by
  have hc : 0 < cos (π / 10) := by
    apply Real.cos_pos_of_mem_Ioo; constructor <;> linarith [Real.pi_pos]
  have h2 : π / 5 = 2 * (π / 10) := by ring
  rw [h2, Real.sin_two_mul, Real.cos_two_mul, Real.tan_eq_sin_div_cos]
  have : 2 * cos (π / 10) ^ 2 - 1 + 1 = 2 * cos (π / 10) * cos (π / 10) := by ring
  rw [this, div_eq_div_iff (by positivity) hc.ne']
  ring

/-- (d') Hence with ψ = 0, θ = π/10 (18°) satisfies Formula A, and it is the
unique solution in (−π/2, π/2). -/
theorem zero_tilt_skew (θ : ℝ) (hθ : θ ∈ Set.Ioo (-(π / 2)) (π / 2)) :
    tan θ = sin (π / 5) / (cos (π / 5) + cos 0) ↔ θ = π / 10 := by
  rw [Real.cos_zero, zero_tilt_tan]
  constructor
  · intro h
    have h10 : π / 10 ∈ Set.Ioo (-(π / 2)) (π / 2) := by
      constructor <;> linarith [Real.pi_pos]
    exact Real.injOn_tan hθ h10 h
  · rintro rfl; rfl

end Braarudosphaera

#print axioms Braarudosphaera.euler_closure
#print axioms Braarudosphaera.phi_sq
#print axioms Braarudosphaera.cos_pi_div_five_eq_phi_half
#print axioms Braarudosphaera.skew_algebra
#print axioms Braarudosphaera.skew_formula_A
#print axioms Braarudosphaera.zero_tilt_tan
#print axioms Braarudosphaera.zero_tilt_skew
