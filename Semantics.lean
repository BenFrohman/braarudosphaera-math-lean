/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Braarudosphaera_math

/-!
# Semantics

Truth Gate semantics lock for `Braarudosphaera_math.lean` and
`manuscript/Braarudosphaera_bigelowii_manuscript.tex` (Version 1.1.2,
DOI 10.5281/zenodo.25373019, concept DOI 10.5281/zenodo.23898535).
-/

-- BEGIN PAPER TRANSCRIPTION
/-- Independent literal Lean transcription of the seven pure-mathematics statements in
`manuscript/Braarudosphaera_bigelowii_manuscript.tex`
(sha256: `3390e73ba9b0ddd3b35126c8640470d44b3713adf368dc1bcce514b49b722aa9`,
Section: Appendix A.4, Machine-Checked Lean 4 Verification).

Verbatim English quote from `manuscript/Braarudosphaera_bigelowii_manuscript.tex`:
> 1. For any natural numbers $V, E, F$ satisfying $V - E + F = 2$, $2E = 5F$, and $3V = 5F$, we have $F = 12$, $E = 30$, and $V = 20$.
> 2. The golden ratio $\phi = (1 + \sqrt{5})/2$ satisfies $\phi^2 = \phi + 1$.
> 3. $\cos(\pi/5) = \phi/2$ (equivalently $\cos 36^\circ = \phi/2$).
> 4. For any real angles $\alpha, \theta, \psi$ with $\sin\alpha\cos\theta - \cos\alpha\sin\theta \neq 0$, $\cos\psi \neq 0$, $\cos\theta \neq 0$, and $\cos\alpha + \cos\psi \neq 0$, the identity $\sin\theta / (\sin\alpha\cos\theta - \cos\alpha\sin\theta) = 1/\cos\psi$ implies $\tan\theta = \sin\alpha / (\cos\alpha + \cos\psi)$.
> 5. Specializing to $\alpha = \pi/5$ ($36^\circ$), under the corresponding nonzero-denominator conditions, $\sin\theta / (\sin(\pi/5)\cos\theta - \cos(\pi/5)\sin\theta) = 1/\cos\psi$ implies $\tan\theta = \sin(\pi/5) / (\cos(\pi/5) + \cos\psi)$.
> 6. At zero tilt ($\psi = 0$), $\sin(\pi/5) / (\cos(\pi/5) + 1) = \tan(\pi/10)$.
> 7. For any $\theta \in (-\pi/2, \pi/2)$, $\tan\theta = \sin(\pi/5) / (\cos(\pi/5) + \cos 0)$ holds if and only if $\theta = \pi/10$ ($18^\circ$).
-/
def paper_claim : Prop :=
  (∀ V E F : ℕ,
    ((V : ℤ) - (E : ℤ) + (F : ℤ) = 2 ∧ 2 * E = 5 * F ∧ 3 * V = 5 * F) →
      F = 12 ∧ E = 30 ∧ V = 20) ∧
  (((1 + Real.sqrt 5) / 2) ^ 2 = (1 + Real.sqrt 5) / 2 + 1) ∧
  (Real.cos (Real.pi / 5) = ((1 + Real.sqrt 5) / 2) / 2) ∧
  (∀ α θ ψ : ℝ,
    (Real.sin α * Real.cos θ - Real.cos α * Real.sin θ ≠ 0 ∧
      Real.cos ψ ≠ 0 ∧ Real.cos θ ≠ 0 ∧ Real.cos α + Real.cos ψ ≠ 0) →
    Real.sin θ / (Real.sin α * Real.cos θ - Real.cos α * Real.sin θ) = 1 / Real.cos ψ →
    Real.tan θ = Real.sin α / (Real.cos α + Real.cos ψ)) ∧
  (∀ θ ψ : ℝ,
    (Real.sin (Real.pi / 5) * Real.cos θ - Real.cos (Real.pi / 5) * Real.sin θ ≠ 0 ∧
      Real.cos ψ ≠ 0 ∧ Real.cos θ ≠ 0 ∧ Real.cos (Real.pi / 5) + Real.cos ψ ≠ 0) →
    Real.sin θ / (Real.sin (Real.pi / 5) * Real.cos θ - Real.cos (Real.pi / 5) * Real.sin θ) =
      1 / Real.cos ψ →
    Real.tan θ = Real.sin (Real.pi / 5) / (Real.cos (Real.pi / 5) + Real.cos ψ)) ∧
  (Real.sin (Real.pi / 5) / (Real.cos (Real.pi / 5) + 1) = Real.tan (Real.pi / 10)) ∧
  (∀ θ : ℝ,
    (-(Real.pi / 2) < θ ∧ θ < Real.pi / 2) →
    (Real.tan θ = Real.sin (Real.pi / 5) / (Real.cos (Real.pi / 5) + Real.cos 0) ↔
      θ = Real.pi / 10))
-- END PAPER TRANSCRIPTION

/-- Conjunction of the exact seven theorem statements proved in `Braarudosphaera_math.lean`. -/
def formal_claim : Prop :=
  (∀ V E F : ℕ,
    (V : ℤ) - E + F = 2 → 2 * E = 5 * F → 3 * V = 5 * F →
      F = 12 ∧ E = 30 ∧ V = 20) ∧
  (Braarudosphaera.φ ^ 2 = Braarudosphaera.φ + 1) ∧
  (Real.cos (Real.pi / 5) = Braarudosphaera.φ / 2) ∧
  (∀ α θ ψ : ℝ,
    Real.sin α * Real.cos θ - Real.cos α * Real.sin θ ≠ 0 →
    Real.cos ψ ≠ 0 → Real.cos θ ≠ 0 → Real.cos α + Real.cos ψ ≠ 0 →
    Real.sin θ / (Real.sin α * Real.cos θ - Real.cos α * Real.sin θ) = 1 / Real.cos ψ →
    Real.tan θ = Real.sin α / (Real.cos α + Real.cos ψ)) ∧
  (∀ θ ψ : ℝ,
    Real.sin (Real.pi / 5) * Real.cos θ - Real.cos (Real.pi / 5) * Real.sin θ ≠ 0 →
    Real.cos ψ ≠ 0 → Real.cos θ ≠ 0 → Real.cos (Real.pi / 5) + Real.cos ψ ≠ 0 →
    Real.sin θ / (Real.sin (Real.pi / 5) * Real.cos θ - Real.cos (Real.pi / 5) * Real.sin θ) =
      1 / Real.cos ψ →
    Real.tan θ = Real.sin (Real.pi / 5) / (Real.cos (Real.pi / 5) + Real.cos ψ)) ∧
  (Real.sin (Real.pi / 5) / (Real.cos (Real.pi / 5) + 1) = Real.tan (Real.pi / 10)) ∧
  (∀ θ : ℝ,
    θ ∈ Set.Ioo (-(Real.pi / 2)) (Real.pi / 2) →
    (Real.tan θ = Real.sin (Real.pi / 5) / (Real.cos (Real.pi / 5) + Real.cos 0) ↔
      θ = Real.pi / 10))

/-- Two-directional equivalence between the formal theorems of `Braarudosphaera_math.lean`
and the independent manuscript transcription `paper_claim`. -/
theorem intended_correspondence : formal_claim ↔ paper_claim := by
  constructor
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro V E F ⟨heuler, hE, hV⟩
      exact h1 V E F heuler hE hV
    · rw [Braarudosphaera.φ] at h2; exact h2
    · rw [Braarudosphaera.φ] at h3; exact h3
    · intro α θ ψ ⟨hD, hψ, hθ, hS⟩ h
      exact h4 α θ ψ hD hψ hθ hS h
    · intro θ ψ ⟨hD, hψ, hθ, hS⟩ h
      exact h5 θ ψ hD hψ hθ hS h
    · exact h6
    · intro θ hθ
      exact h7 θ (Set.mem_Ioo.mpr hθ)
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro V E F heuler hE hV
      exact h1 V E F ⟨heuler, hE, hV⟩
    · rw [Braarudosphaera.φ]; exact h2
    · rw [Braarudosphaera.φ]; exact h3
    · intro α θ ψ hD hψ hθ hS h
      exact h4 α θ ψ ⟨hD, hψ, hθ, hS⟩ h
    · intro θ ψ hD hψ hθ hS h
      exact h5 θ ψ ⟨hD, hψ, hθ, hS⟩ h
    · exact h6
    · intro θ hθ
      exact h7 θ (Set.mem_Ioo.mp hθ)

/-- Inhabitation of `formal_claim` by the seven theorems of `Braarudosphaera_math.lean`. -/
theorem formal_claim_proved : formal_claim :=
  ⟨Braarudosphaera.euler_closure,
   Braarudosphaera.phi_sq,
   Braarudosphaera.cos_pi_div_five_eq_phi_half,
   Braarudosphaera.skew_algebra,
   Braarudosphaera.skew_formula_A,
   Braarudosphaera.zero_tilt_tan,
   Braarudosphaera.zero_tilt_skew⟩

/-- Locked public theorem inhabiting `paper_claim` via `intended_correspondence.mp`. -/
theorem paper_claim_locked : paper_claim :=
  intended_correspondence.mp formal_claim_proved
