# TRUTH GATE

Author: Benjamin Stanley Frohman. This file is the root instruction for every person and automated
agent touching this repository. Load it before editing any Lean module or public claim.
Nothing from this repository is published, released, deposited on Zenodo, or cited unless the
`truth-gate` workflow is green on the exact commit being cited.

## The vacuity trap

A manuscript states its claims in English, while Lean checks `formal_claim ↔ paper_claim` once
`paper_claim` is written in Lean. If `paper_claim` were defined as `formal_claim`, unfolded to it,
or aliased it, then `intended_correspondence` would collapse to `Iff.rfl` and certify nothing.
That is forbidden.

## The lock in this repository

* `Semantics.lean` defines:
  * `paper_claim : Prop` inside the `-- BEGIN PAPER TRANSCRIPTION` / `-- END PAPER TRANSCRIPTION`
    region, written independently in Mathlib vocabulary from the verbatim English quote in
    `manuscript/Braarudosphaera_bigelowii_manuscript.tex` (Appendix A.4), carrying the quote,
    repo file path, SHA-256 of the `.tex`, and section in its doc comment, and never referencing
    `formal_claim` or any symbol from `Braarudosphaera_math.lean`.
  * `formal_claim : Prop`, the conjunction of the exact seven theorem statements proved in
    `Braarudosphaera_math.lean`.
  * `theorem intended_correspondence : formal_claim ↔ paper_claim`, proved in both directions
    without `Iff.rfl` or `rfl`, using only `propext`, `Classical.choice`, and `Quot.sound`.
  * `theorem paper_claim_locked : paper_claim := intended_correspondence.mp formal_claim_proved`.
* `truth-gate.lock.json` records the lock status (`locked`), `locked_by`, `locked_on`,
  `paper_sha256`, `transcriptionRegionSha256`, statement hashes, and toolchain.
* `scripts/verify-lock.sh` and `.github/workflows/truth-gate.yml` fail hard on any `sorry`,
  `admit`, `native_decide`, nonstandard axiom, missing `Semantics.lean` or correspondence,
  aliased `paper_claim`, `Iff.rfl`/`rfl` correspondence, missing quote or SHA-256, hash drift,
  or failed `lake build`.

Only the seven pure-mathematics identities in `Braarudosphaera_math.lean` are formalized and
certified by the Lean 4 kernel; no physical, crystallographic, hydrodynamic, or biological claims
are formalized.
