/-
Copyright (c) 2026 Benjamin Stanley Frohman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Benjamin Stanley Frohman
-/

import Braarudosphaera_math

/-!
# AxiomsCheck

`#print axioms` for every theorem of `Braarudosphaera_math.lean` (the file attached to
Zenodo draft 25139505), plus a `#check` of each statement.
-/

#check @Braarudosphaera.euler_closure
#check @Braarudosphaera.phi_sq
#check @Braarudosphaera.cos_pi_div_five_eq_phi_half
#check @Braarudosphaera.skew_algebra
#check @Braarudosphaera.skew_formula_A
#check @Braarudosphaera.zero_tilt_tan
#check @Braarudosphaera.zero_tilt_skew

#print axioms Braarudosphaera.euler_closure
#print axioms Braarudosphaera.phi_sq
#print axioms Braarudosphaera.cos_pi_div_five_eq_phi_half
#print axioms Braarudosphaera.skew_algebra
#print axioms Braarudosphaera.skew_formula_A
#print axioms Braarudosphaera.zero_tilt_tan
#print axioms Braarudosphaera.zero_tilt_skew
