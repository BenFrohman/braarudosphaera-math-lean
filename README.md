# braarudosphaera-math-lean

[![Lean CI](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/lean-ci.yml/badge.svg)](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/lean-ci.yml)
[![Truth Gate](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/truth-gate.yml/badge.svg)](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/truth-gate.yml)
[![Kernel Certificate](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/kernel-certificate.yml/badge.svg)](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/kernel-certificate.yml)
[![Lean Header](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/lean-header.yml/badge.svg)](https://github.com/BenFrohman/braarudosphaera-math-lean/actions/workflows/lean-header.yml)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25373019.svg)](https://doi.org/10.5281/zenodo.25373019)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)

Machine-checked Lean 4 formalization, Truth Gate semantics lock, and companion manuscript for
**Benjamin Stanley Frohman**, *The Geometric, Crystallographic, and Hydrodynamic Blueprint of
Braarudosphaera bigelowii: A Structural Principle for Dodecahedral Biomineralization*
(Version 1.1.2, December 18, 2026).

* **Author:** Benjamin Stanley Frohman (Independent Researcher, Texas, United States)
* **ORCID:** [0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718)
* **Zenodo Version 1.1.2 DOI:** [10.5281/zenodo.25373019](https://doi.org/10.5281/zenodo.25373019)
* **Zenodo Concept DOI (all versions):** [10.5281/zenodo.23898535](https://doi.org/10.5281/zenodo.23898535)
* **Pinned Lean toolchain:** `leanprover/lean4:v4.30.0` (Mathlib `v4.30.0`)

## Formalized pure-mathematics scope (`paper_claim`)

This repository machine-checks the seven pure-mathematics identities used in Section 2 and
Appendix A.3 of the manuscript, and locks their equivalence to an independent Mathlib transcription
via `intended_correspondence : formal_claim ↔ paper_claim` in `Semantics.lean`. Only these
seven pure-mathematics statements are formalized by the Lean 4 kernel; no physical, crystallographic,
hydrodynamic, or biological claims from the manuscript are formalized or certified.

1. **Euler closure (`Braarudosphaera.euler_closure`):** For any natural numbers $V, E, F$ satisfying
   $V - E + F = 2$, $2E = 5F$, and $3V = 5F$, we have $F = 12$, $E = 30$, and $V = 20$.
2. **Golden ratio identity (`Braarudosphaera.phi_sq`):** With $\phi = (1 + \sqrt{5})/2$,
   $\phi^2 = \phi + 1$.
3. **Pentagonal cosine (`Braarudosphaera.cos_pi_div_five_eq_phi_half`):**
   $\cos(\pi/5) = \phi/2$ (equivalently $\cos 36^\circ = \phi/2$).
4. **General skew-angle algebra (`Braarudosphaera.skew_algebra`):** For any real angles
   $\alpha, \theta, \psi$ with $\sin\alpha\cos\theta - \cos\alpha\sin\theta \neq 0$,
   $\cos\psi \neq 0$, $\cos\theta \neq 0$, and $\cos\alpha + \cos\psi \neq 0$, the identity
   $\sin\theta / (\sin\alpha\cos\theta - \cos\alpha\sin\theta) = 1 / \cos\psi$ implies
   $\tan\theta = \sin\alpha / (\cos\alpha + \cos\psi)$.
5. **Formula A at $\alpha = \pi/5$ (`Braarudosphaera.skew_formula_A`):** Specializing to
   $\alpha = \pi/5$ ($36^\circ$) under the corresponding nonzero-denominator conditions yields
   $\tan\theta = \sin(\pi/5) / (\cos(\pi/5) + \cos\psi)$.
6. **Zero-tilt tangent identity (`Braarudosphaera.zero_tilt_tan`):**
   $\sin(\pi/5) / (\cos(\pi/5) + 1) = \tan(\pi/10)$.
7. **Zero-tilt uniqueness (`Braarudosphaera.zero_tilt_skew`):** For any
   $\theta \in (-\pi/2, \pi/2)$,
   $\tan\theta = \sin(\pi/5) / (\cos(\pi/5) + \cos 0)$ holds if and only if
   $\theta = \pi/10$ ($18^\circ$).

## Repository layout

| Path | Purpose |
| --- | --- |
| `Braarudosphaera_math.lean` | Machine-checked Lean 4 proofs of the seven pure-mathematics identities |
| `Semantics.lean` | Truth Gate semantics lock (`paper_claim`, `formal_claim`, `intended_correspondence`, `paper_claim_locked`) |
| `AxiomsCheck.lean` | `#check` and `#print axioms` audit for every theorem in `Braarudosphaera_math` and `Semantics` |
| `truth-gate.lock.json` | Locked hashes for `manuscript/Braarudosphaera_bigelowii_manuscript.tex`, `paper_claim`, `formal_claim`, and transcription region |
| `TRUTH_GATE.md` | Root Truth Gate policy and vacuity-trap rules |
| `manuscript/` | Version 1.1.2 manuscript in `.tex`, `.pdf`, `.md`, `.html`, `.docx`, and `pentalith_sketch.png` |
| `scripts/verify-lock.sh` | Automated Truth Gate static, build, and axiom verification |
| `.github/workflows/` | Official GitHub Actions workflows (`lean-ci.yml`, `truth-gate.yml`, `kernel-certificate.yml`, `lake-manifest.yml`, `layout.yml`, `lean-header.yml`) |
| `SECURITY.md` | Private security reporting policy |
| `CITATION.cff`, `NOTICE`, `LICENSE` | Citation metadata, attribution notice, and Apache-2.0 license |

## Reproducible local build and verification

```bash
lake exe cache get
lake build Braarudosphaera_math Semantics
lake env lean AxiomsCheck.lean
bash scripts/verify-lock.sh --require-locked
```

## Kernel axiom report (`#print axioms`)

Every theorem in `Braarudosphaera_math.lean` and `Semantics.lean` builds with zero `sorry`,
zero `admit`, zero `native_decide`, and depends only on Lean's three standard axioms:

```text
'Braarudosphaera.euler_closure' depends on axioms: [propext, Classical.choice, Quot.sound]
'Braarudosphaera.phi_sq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Braarudosphaera.cos_pi_div_five_eq_phi_half' depends on axioms: [propext, Classical.choice, Quot.sound]
'Braarudosphaera.skew_algebra' depends on axioms: [propext, Classical.choice, Quot.sound]
'Braarudosphaera.skew_formula_A' depends on axioms: [propext, Classical.choice, Quot.sound]
'Braarudosphaera.zero_tilt_tan' depends on axioms: [propext, Classical.choice, Quot.sound]
'Braarudosphaera.zero_tilt_skew' depends on axioms: [propext, Classical.choice, Quot.sound]
'intended_correspondence' depends on axioms: [propext, Classical.choice, Quot.sound]
'formal_claim_proved' depends on axioms: [propext, Classical.choice, Quot.sound]
'paper_claim_locked' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## License and AI-assistance disclosure

Licensed under the Apache License, Version 2.0 (see `LICENSE` and `NOTICE`).
Sole author: Benjamin Stanley Frohman. AI assistance (Grok) was used in preparing the Lean 4
packaging, Truth Gate scaffolding, and CI configuration.
