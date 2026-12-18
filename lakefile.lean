/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Lake

/-!
# lakefile

Lake configuration for the Braarudosphaera bigelowii pure-mathematics module and Truth Gate.
-/

open Lake DSL

package «braarudosphaera-math-lean» where
  -- add package configuration options here

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.30.0"

@[default_target]
lean_lib «Braarudosphaera_math» where
  -- Root module Braarudosphaera_math.lean
  globs := #[.one `Braarudosphaera_math]

@[default_target]
lean_lib «Semantics» where
  -- Truth Gate semantics lock (Semantics.lean)
  globs := #[.one `Semantics]
