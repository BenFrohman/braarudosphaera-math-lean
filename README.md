# braarudosphaera-math-lean

Official GitHub CI kernel certificate for `Braarudosphaera_math.lean`, the Lean file attached to
Benjamin Stanley Frohman's preprint *The Geometric, Crystallographic, and Hydrodynamic Blueprint
of Braarudosphaera bigelowii* (Zenodo draft v1.1.1, DOI [10.5281/zenodo.25139505](https://doi.org/10.5281/zenodo.25139505);
concept DOI [10.5281/zenodo.23898535](https://doi.org/10.5281/zenodo.23898535)).

The repository packaging and CI configuration were prepared with AI assistance (Grok); Grok is
not an author. Author: Benjamin Stanley Frohman.

## Contents

`Braarudosphaera_math.lean` is the attached file (sha256
`c23165afe6829b5c674ff913efc28d185092674a5600b4e78f1c81ceba151614`) with only the Apache-2.0
copyright header prepended (plus one blank line and a module docstring
`/-! # Braarudosphaera_math ... -/` required by the header check). No theorem statement or proof was changed. It checks pure-mathematics
steps only; no physical or biological claim of the preprint is certified.

| Theorem | Statement (informal) |
|---|---|
| `Braarudosphaera.euler_closure` | A closed shell of pentagons, three per vertex, with Euler's formula `V - E + F = 2`, `2E = 5F`, `3V = 5F`, has `F = 12`, `E = 30`, `V = 20` |
| `Braarudosphaera.phi_sq` | `φ² = φ + 1` for `φ = (1 + √5)/2` |
| `Braarudosphaera.cos_pi_div_five_eq_phi_half` | `cos(π/5) = φ/2` |
| `Braarudosphaera.skew_algebra` | From `sin θ / (sin α cos θ − cos α sin θ) = 1 / cos ψ`, derive `tan θ = sin α / (cos α + cos ψ)` (general `α`, with the stated nonzero side conditions) |
| `Braarudosphaera.skew_formula_A` | The same at `α = π/5` (Formula A) |
| `Braarudosphaera.zero_tilt_tan` | `sin(π/5)/(cos(π/5)+1) = tan(π/10)` |
| `Braarudosphaera.zero_tilt_skew` | With `ψ = 0`, `θ = π/10` satisfies Formula A and is the unique solution in `(−π/2, π/2)` |

## CI

Workflows (adapted from `BenFrohman/opn-euler-steuerwald-lean`): `lake build`; a scan for
`sorry`, `admit`, `native_decide` and `axiom` declarations; `#print axioms` (`collectAxioms`) on
every theorem; and a lean4checker / leanchecker kernel replay of every module. The logs are
uploaded as the `lean-ci-certificate` and `kernel-certificate` artifacts. No skip or exclusion lists.

## Build

```
lake exe cache get
lake build
lake env lean AxiomsCheck.lean
```

Toolchain: `leanprover/lean4:v4.30.0` (see `lean-toolchain`; Mathlib v4.30.0 pinned in `lake-manifest.json`).

## License

Code: Apache-2.0 (see `LICENSE`, `NOTICE`). Copyright (c) 2026 Benjamin Stanley Frohman.
