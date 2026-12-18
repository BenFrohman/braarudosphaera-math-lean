---
abstract: |
  *Braarudosphaera bigelowii* stands as a deep-time evolutionary
  paradox. While most unicellular phytoplankters evolve complex,
  high-surface-area appendages or lightweight architectures to minimize
  sinking and remain within the photic zone, *B. bigelowii* precipitates
  a dense, geometric exotheca constructed from twelve interlocking
  pentagonal calcite plates (pentaliths) forming a regular pentagonal
  dodecahedron. This paper synthesizes the structural, crystallographic,
  and hydrodynamic properties of this micro-architectural system. By
  contrasting it against the spherical geodesic geometries typical of
  open-ocean coccolithophores, we demonstrate how a rigid topological
  framework, internal golden ratio symmetries, and specific crystal
  alignments collectively optimize mechanical load-bearing capacity and
  drive an ecological specialization tied strictly to energetic coastal
  upwelling systems.

  **Keywords:** *Braarudosphaera bigelowii*, Biomineralization,
  Dodecahedron, Golden Ratio, Hydrodynamics, Stokes’ Law.
author:
- |
  Benjamin Stanley Frohman  
  Independent Researcher  
  ORCID: [0009-0006-7068-3718](https://orcid.org/0009-0006-7068-3718)  
  <frohmanbenjamin@gmail.com>  
  Version 1.1.2  
  DOI:
  [10.5281/zenodo.25373019](https://doi.org/10.5281/zenodo.25373019)
  (version 1.1.2)  
  Concept DOI (all versions):
  [10.5281/zenodo.23898535](https://doi.org/10.5281/zenodo.23898535)
date: December 18, 2026
title: "**The Geometric, Crystallographic, and Hydrodynamic Blueprint of
  *Braarudosphaera bigelowii*: A Structural Principle for Dodecahedral
  Biomineralization**"
---

# Critical Methodology Discussion: Addressing the Non-Spherical Paradox of Stokes’ Law

To maintain mathematical and structural rigor during peer review, a
common critique must be preemptively addressed: Stokes’ Law natively
assumes a perfectly smooth, unyielding sphere. A regular pentagonal
dodecahedron, by definition, introduces 20 sharp vertices, 30 linear
edges, and 12 planar facets that generate localized boundary layer
separations and micro-vortex shedding during descent.

To resolve this discrepancy, the hydrodynamic model introduces a Dynamic
Shape Factor ($`\kappa`$), which acts as a correction coefficient
applied to the classical Stokes’ equation:
``` math
\label{eq:stokes}
v_{\text{actual}} = \frac{v_{\text{classical}}}{\kappa} = \frac{2g(\rho_{\text{organism}} - \rho_{\text{water}})\, r_e^2}{9\mu \cdot \kappa}
```
where:

- $`r_e`$ is the volume-equivalent radius (the radius of a sphere
  possessing the exact same volume as the dodecahedron).

- $`\kappa`$ represents the ratio of the hydrodynamic drag force of the
  non-spherical particle to that of its volume-equivalent sphere.

For a regular dodecahedron settling in a low Reynolds number regime
($`\mathrm{Re} < 0.1`$), empirical settling flume data and boundary
element simulations indicate that its high spatial symmetry causes it to
behave almost identically to a sphere. The sharp edges introduce a
minimal drag penalty, yielding a Dynamic Shape Factor of
$`\kappa \approx 1.04`$ to $`1.06`$ depending on the orientation of
descent (face-first vs. vertex-first).

By implementing this $`\kappa = 1.05`$ correction factor, the classical
sinking velocities are adjusted downward by a mere 5%. This minor offset
preserves the foundational conclusion of the paper: *B. bigelowii*
remains exceptionally heavy and dense, establishing its absolute
requirement for highly turbulent coastal mixing matrices to remain
buoyant.

# Introduction & Comparative Literature Review: Architectural Divergence in the Phytoplankton

To appreciate the mechanical and biological uniqueness of
*Braarudosphaera bigelowii*, its shell architecture must be
systematically contrasted against standard calcareous nannoplankton
designs. Open-ocean coccolithophores overwhelmingly favor spherical or
near-spherical geometries assembled from a high number of overlapping
circular or elliptical plates (e.g., placoliths in *Emiliania huxleyi*
or *Calcidiscus leptoporus*).

## Comparative Geometries: Geodesic Spheres vs. Regular Polyhedra

<div id="tab:compare">

| **Architectural Trait** | **Standard Open-Ocean Coccolithophores (e.g., *E. huxleyi*)** | ***Braarudosphaera bigelowii*** |
|:---|:---|:---|
| Shell Geometry | Spherical approximation via overlapping scales (Geodesic sphere) | Strict Platonic Solid (Regular Pentagonal Dodecahedron) |
| Plate Count ($`F`$) | Variable and dynamic; typically 30 to 100+ overlapping shields | Inflexible topological boundary; strictly 12 pentaliths |
| Symmetry Group | Infinite rotational symmetry ($`SO(3)`$) approximated macroscopically | Icosahedral symmetry ($`I_h`$), tracking 5-fold radial substructures |
| Plate Boundaries | Overlapping margins secured by flexible organic polysaccharides | Interlocking planar sutures meeting at exact 3D dihedral angles |
| Mechanical Strategy | Compliance; sliding plates deform under local point-loading | High rigidity; compressive loads distributed via arching keystones |
| Buoyancy Profile | Optimized for low-density suspension in quiet open-ocean waters | Optimized for heavy, rapid ballast and sinking in coastal settings |

Comparative geometries of standard open-ocean coccolithophores and
*Braarudosphaera bigelowii*.

</div>

Open-ocean architectures prioritize flexible modularity. By overlapping
multiple placoliths, an expanding cell can seamlessly adjust its shell
volume during growth phases. If a single plate is compromised, the
remaining overlapping shields maintain shell integrity.

*Braarudosphaera bigelowii* abandons this strategy entirely. It relies
on a non-overlapping, edge-to-edge interlocking geometry. There is no
structural redundancy: if one plate fails to close, the entire 3D shell
remains open. This strict constraint is governed by precise mathematical
boundaries.

# Topological Theory and Shell Closure Rules

The assembly of the *B. bigelowii* exotheca is dictated by topological
laws rather than random packing or an arbitrary “5+1” grouping. Casual
inspection of planar net projections or flattened fossil specimens
frequently highlights a central plate ringed by five perimeter plates.
However, the completion of a stable, convex 3D shell composed entirely
of pentagonal faces requires adherence to the handshaking lemma for
polyhedra and Euler’s characteristic.

For any closed, regular solid where exactly three faces ($`F`$) meet at
every vertex ($`V`$), the structural equations must balance:

## The Edge-to-Face Correction

Each individual pentagonal face possesses 5 edges. If the faces were
completely independent, the total edge count would be $`5F`$. Because
every single edge is shared symmetrically between exactly two adjacent
faces (the handshaking principle), the actual edge count ($`E`$) is
reduced by half:
``` math
E = \frac{5F}{2}
```

## The Vertex-to-Face Relation

Since exactly three faces converge at every vertex, each vertex is
shared by a factor of 3. A pentagon contains 5 vertices, yielding an
actual vertex count of:
``` math
V = \frac{5F}{3}
```

## Topological Resolution via Euler’s Formula

Plugging these structural requirements into Euler’s characteristic
($`V - E + F = 2`$) yields:
``` math
\frac{5F}{3} - \frac{5F}{2} + F = 2
```
To clear the fractional denominators, we multiply the entire expression
by a factor of 6:
``` math
10F - 15F + 6F = 12 \implies F = 12
```
This topological validation confirms that the shell must strictly
comprise 12 faces to achieve a completely closed, convex regular solid
without spatial gaps or overlapping segments.

## Topological closure

*\[Addition by the author in this version.\]* Consider a closed shell
built entirely of pentagonal plates with exactly three faces meeting at
each vertex. Because every edge is shared by exactly two faces (the
handshaking principle, $`\sum \text{edges of faces} = 2E`$), and every
vertex by exactly three,
``` math
2E = 5F, \qquad 3V = 5F.
```
Substituting $`E = 5F/2`$ and $`V = 5F/3`$ into Euler’s formula
$`V - E + F = 2`$ gives
``` math
\frac{5F}{3} - \frac{5F}{2} + F = \frac{F}{6} = 2 \quad\Longrightarrow\quad F = 12.
```
Onlookers sometimes assume a naive $`(5+1)`$ rule from 2D micrographs,
in which a central plate is ringed by five neighbours; the real
constraint, however, is topological.

## Golden-ratio architecture of the pentalith (Larsen 2018)

Larsen reports that each pentalith of *B. bigelowii* consists of five
truncated golden triangles . The construction is as follows. A golden
triangle is an isosceles triangle with angles
$`36^\circ`$–$`72^\circ`$–$`72^\circ`$ whose side-to-base ratio equals
``` math
\phi = \frac{1+\sqrt{5}}{2},
```
an irrational algebraic number, the positive root of $`x^2 = x + 1`$.
Inscribe such a golden triangle in the regular pentagon with its base on
one side of the pentagon and its apex at the opposite vertex. Truncating
it by the line through the other two pentagon vertices yields an
isosceles trapezoid. Five such segments, rotated successively by
$`72^\circ`$, tile the pentalith and are joined along sutures
(Figure <a href="#fig:pentalith" data-reference-type="ref"
data-reference="fig:pentalith">1</a>).

<figure id="fig:pentalith">
<img src="pentalith_sketch.png" style="width:55.0%" />
<figcaption>Schematic of a <em>B. bigelowii</em> pentalith: five
trapezoidal segments (truncated golden triangles, after Larsen 2018)
joined along radial sutures. Author’s sketch, not to scale.</figcaption>
</figure>

Larsen reports that two measurements of a single nannolith suffice to
give the cell volume, mass and calcite content, and that *B. bigelowii*
is “the smallest known plant species” to use golden-ratio morphology .

Golden-ratio geometry thus operates locally within each plate, while
polyhedral topology governs the global closure of the twelve plates into
a regular dodecahedron (not a sphere).

# Materials & Methods: Mathematical Modeling of Lattice Obliquity and Volume

To resolve the spatial mechanics of the *B. bigelowii* pentalith, this
study replicates the geometric parameters formalized by Stuart H. Larsen
(2018) . We define the transformations required to convert flat, 2D
pentagonal planes into an interconnected, curved 3D shell.

## Modeling the Truncated Golden Triangle (Golden Trapezium)

Each pentalith face is modeled as a composite of five golden trapeziums.
We establish a flat Cartesian reference frame where the origin $`(0,0)`$
represents the central morphological center of the plate. A perfect
golden triangle possesses a vertex angle of $`\alpha = 36^\circ`$ and
base angles of $`\beta = 72^\circ`$. The ratio of the long side $`L`$ to
the base $`b`$ is exactly defined by the golden ratio:
``` math
\phi = \frac{1 + \sqrt{5}}{2} \approx 1.618
```
To account for the non-zero area of the central core initialization
zone, we introduce a truncation factor $`k`$, slicing the triangle
parallel to the base at a distance $`d_{\text{trunc}}`$ from the origin.
This scales the inner baseline length to:
``` math
b_{\text{inner}} = k \cdot b
```
The resulting segments are five identical trapeziums whose internal
lateral margins define the suture boundaries.

## Modeling Crystal Axis Shifts and Suture Obliquity

In an uncurved, isolated biomineral plate, the calcite (CaCO$`_3`$)
crystals precipitate with their optical $`c`$-axis orthogonal to the
sheet, and their secondary $`a`$-axes $`\langle 11\bar{2}0 \rangle`$
extending radially along straight lines ($`\theta_0 = 72^\circ`$
intervals).

To introduce the mandatory three-dimensional spherical curvature
required to build a closed dodecahedron, the organism forces a
nucleation tilt. Let the tilted $`c`$-axis be defined by a
transformation matrix modifying the crystal coordinate system:
``` math
\mathbf{R}_c = \begin{bmatrix}
\cos\psi & 0 & \sin\psi \\
0 & 1 & 0 \\
-\sin\psi & 0 & \cos\psi
\end{bmatrix}
```
where $`\psi`$ represents the angular deviation of the $`c`$-axis away
from the surface normal vector.

Because the crystal lattices of adjacent trapeziums are canted in
conflicting directions, their expanding growth fronts cannot meet along
a straight radial line. The resulting compromise boundary is calculated
by solving for the spatial intersection of two adjacent growth tensors,
yielding a clockwise suture obliquity angle ($`\theta_{\text{skew}}`$):
``` math
\label{eq:skew}
\theta_{\text{skew}} = \arctan\left(\frac{\sin(36^\circ)}{\cos(36^\circ) + \cos\psi}\right)
```

<div class="center">

</div>

This mathematical rotation allows the micro-laminar growth layers within
each golden trapezium to lock together under tension, curving the final
pentalith into a shallow dome.

# Mathematical Derivation of Dodecahedral Volume via $`\phi`$

To calculate the overall mass, density, and biogenic volume of the cell,
the 3D volume of a regular dodecahedron is derived using its geometric
relationship to the golden ratio. A regular dodecahedron with edge
length $`a`$ can be disassembled into 12 identical pentagonal pyramids
whose vertices all meet at the exact center of the polyhedron.

## Step 1: Solving the Circumradius ($`R`$)

By placing a dodecahedron into a 3D Cartesian coordinate system, its 20
vertices can be mapped using $`\phi`$ (where $`\phi^2 = \phi + 1`$):

- 8 vertices of an inscribed cube: $`(\pm1, \pm1, \pm1)`$

- 12 vertices forming intersecting golden rectangles:
  $`(0, \pm\phi, \pm\frac{1}{\phi})`$,
  $`(\pm\frac{1}{\phi}, 0, \pm\phi)`$,
  $`(\pm\phi, \pm\frac{1}{\phi}, 0)`$

For a reference dodecahedron with an edge length of $`a = 2`$, the
distance from the origin $`(0,0,0)`$ to the vertex $`(1,1,1)`$ is:
``` math
R = \sqrt{1^2 + 1^2 + 1^2} = \sqrt{3}
```
Scaling this relationship to a baseline edge length $`a`$, the
circumradius becomes:
``` math
R = a \frac{\sqrt{3}\, \phi}{2} = a \frac{\sqrt{3}(1 + \sqrt{5})}{4}
```

## Step 2: Solving the Inradius / Pyramid Height ($`r`$)

The height of each internal pyramid matches the radius of an inscribed
sphere ($`r`$) touching the center of each pentagonal face. Using
right-triangle geometry between the center, a vertex, and a face center:
``` math
r = a \frac{\phi^2}{2\sqrt{3 - \phi}}
```
Using the algebraic properties of the golden ratio, this expression
simplifies to:
``` math
r = a \frac{\phi}{2} \sqrt{1 + \frac{\phi^2}{5}} = a \frac{\sqrt{25 + 11\sqrt{5}}}{2\sqrt{10}}
```

## Step 3: Determining the Total Volume ($`V`$)

The area of a single regular pentagonal face with edge length $`a`$
relies directly on $`\phi`$:
``` math
A_{\text{face}} = \frac{5}{4} a^2 \tan(54^\circ) = \frac{1}{4} a^2 \sqrt{25 + 10\sqrt{5}}
```
The volume of one internal pyramid is
$`\frac{1}{3} \times A_{\text{face}} \times r`$. Multiplying this by all
12 faces yields the total volume formula:
``` math
V = 12 \times \left( \frac{1}{3} \cdot A_{\text{face}} \cdot r \right) = 4 \cdot A_{\text{face}} \cdot r
```
Substituting $`A_{\text{face}}`$ and $`r`$ into this equation and
collapsing the radicals via $`\phi`$ results in the final volume
formula:
``` math
V = a^3 \frac{15 + 7\sqrt{5}}{4} = a^3 (15\phi - 10) \approx 7.663\, a^3
```

# Results: Hydrodynamic Modeling and Sinking Velocity

By separating the dense biogenic calcite armor from the fluid-equivalent
cytoplasm core, we model the precise sinking dynamics of the cell using
Stokes’ Law corrected for structural deviations via the Dynamic Shape
Factor ($`\kappa = 1.05`$).

## Physiological Inputs

<div id="tab:inputs">

| **Parameter** | **Symbol** | **Value** |
|:---|:---|---:|
| Calcite Density | $`\rho_{\text{calcite}}`$ | 2,710 kg/m$`^3`$ |
| Cytoplasm Density | $`\rho_{\text{cyto}}`$ | 1,025 kg/m$`^3`$ |
| Seawater Density (at 15 C, 30 PSU) | $`\rho_{\text{water}}`$ | 1,024 kg/m$`^3`$ |
| Seawater Viscosity | $`\mu`$ | 0.00114 Pa$`\cdot`$s |
| Pentalith Thickness | $`t`$ | 1.5 $`\mu`$m |

Physiological inputs to the hydrodynamic model.

</div>

## Hydrodynamic Modeling Equation

``` math
v_{\text{actual}} = \frac{2g(\rho_{\text{organism}} - \rho_{\text{water}})\, r_e^2}{9\mu \cdot \kappa}
```
For a baseline cell with a volume-equivalent radius ($`r_e`$) of
6 $`\mu`$m (outer diameter of 12 $`\mu`$m):

- Total Cell Volume ($`V_{\text{total}}`$):
  $`\approx 9.05 \times 10^{-16}`$ m$`^3`$

- Cytoplasm Core Volume ($`V_{\text{inner}}`$):
  $`\approx 3.82 \times 10^{-16}`$ m$`^3`$ (Radius
  $`= r_e - t = 4.5`$ $`\mu`$m)

- Calcite Exotheca Volume ($`V_{\text{calcite}}`$):
  $`V_{\text{total}} - V_{\text{inner}} \approx 5.23 \times 10^{-16}`$ m$`^3`$

This model maps an average cell density ($`\rho_{\text{organism}}`$) of
1,999.14 kg/m$`^3`$. When evaluated across the standard biological range
of cell radii (4 $`\mu`$m to 8 $`\mu`$m), the terminal velocity
progresses according to the following hydrodynamic distribution: extreme
sinking rates of approximately 3.21 to 7.88 meters per day.

These extreme sinking rates indicate that *B. bigelowii* would rapidly
drop out of the photic zone in calm, stratified waters. Consequently,
its geometric mass serves as an evolutionary filter, limiting its
ecological niche to highly turbulent, well-mixed coastal shelf
environments where upward vertical mixing counteracts its high density.

# Discussion: Geochemical Impact and Deep-Time Evolutionary Resilience

## The K-Pg Extinction Survival Paradox

The Cretaceous-Paleogene (K-Pg) mass extinction ($`\approx 66`$ Ma)
eradicated over 90% of open-ocean calcareous nannoplankton due to sudden
ocean acidification and the collapse of the surface photic zone. Yet,
*B. bigelowii* survived to form massive opportunistic “disaster blooms”
in the earliest Paleocene. This resilience is directly attributed to its
structural geometry and metabolic adaptations:

1.  **Low Surface-Area-to-Volume Ratio:** The dodecahedron is the most
    volume-efficient regular solid using pentagons. Its thick,
    interlocked pentaliths minimized the surface area exposed to
    corrosive, acidified surface waters, acting as a physical shield.

2.  **The Nitroplast Endosymbiont:** *B. bigelowii* hosts an integrated
    nitrogen-fixing bacterial organelle (the nitroplast). While other
    nannoplankton starved due to the collapse of the marine nitrate
    pump, *B. bigelowii* fixed its own nitrogen directly from dissolved
    gas, enabling rapid growth under highly disrupted nutrient
    conditions.

## Carbon Accounting of a Disaster Bloom

The high sinking velocity driven by this dodecahedral geometry
guarantees that carbon fixed by *B. bigelowii* is rapidly exported
directly to the seafloor rather than redissolving in the upper water
column.

To quantify this geochemical pump during a localized coastal bloom:

- Dry Calcite Mass per Cell ($`M_{\text{calcite}}`$):
  $`V_{\text{calcite}} \times \rho_{\text{calcite}} \approx 1.417 \times 10^{-12}`$ kg
  (1.417 pg)

- Bloom Density: 10,000 cells/mL ($`1 \times 10^{7}`$ cells/m$`^3`$)

- Bloom Dimensions: Area of 100 km$`^2`$ over a depth of 20 m
  ($`V_{\text{bloom}} = 2 \times 10^9`$ m$`^3`$)

``` math
\text{Total Cells} = 2 \times 10^9 \text{ m}^3 \times 1 \times 10^7 \text{ cells/m}^3 = 2 \times 10^{16} \text{ cells}
```
``` math
\text{Total Calcite Tonnage} = 2 \times 10^{16} \text{ cells} \times 1.417 \times 10^{-12} \text{ kg/cell} = 28{,}340 \text{ kg}
```
A single localized coastal bloom pulls 28.34 metric tons of pure calcium
carbonate out of the ambient water column, depositing it rapidly onto
the seafloor. Across geological timescales, this math-driven survival
strategy resulted in thick, globally identifiable limestone strata,
recording a major biological carbon pump that survived major global
extinction events.

# Appendix: Mathematical Proof of Crystal Lattice Skew and Suture Obliquity ($`\theta_{\text{skew}}`$)

*Note: As stated in Section 3, the following derivation of
$`\theta_{\text{skew}}`$ and its dependence on the lattice tilt angle
$`\psi`$ constitutes an original modeling extension. It is obtained from
geometric and growth-front balance assumptions and has not been directly
measured on <span class="upright">B. bigelowii</span> specimens.*

## A.1 Geometric Framing in the 2D Planar Base

Let an individual pentalith face be mapped onto a flat 2D coordinate
system where the origin $`\mathbf{O}(0,0)`$ represents the central
morphological center of the plate. The face is divided into five
segments, each derived from a golden triangle with a vertex angle
$`\alpha = 36^\circ`$ ($`\pi/5`$ radians) and two base angles
$`\beta = 72^\circ`$ ($`2\pi/5`$ radians).

Let a primary unskewed radial segment boundary lie along the positive
$`x`$-axis. The adjacent unskewed boundary lies at an angle of
$`\alpha = 36^\circ`$. Thus, the ideal geometric segment spans the
angular domain:
``` math
\Theta_0 = \left[0, \frac{\pi}{5}\right]
```

## A.2 Introducing the 3D Vector Translation and Lattice Tilt

To construct a closed, convex dodecahedron, the pentalith must possess a
three-dimensional dome curvature. This requires tilting the unit normal
vector of the crystal lattice away from the orthogonal $`z`$-axis.

Let $`\hat{\mathbf{n}}_0 = (0,0,1)^T`$ be the surface normal of a flat
plate. We introduce a biogenic lattice tilt by an angle $`\psi`$ about
the segment’s axis of symmetry ($`\theta = 18^\circ`$). The
transformation matrix $`\mathbf{R}_c(\psi)`$ maps the tilted
crystallographic $`c`$-axis vector ($`\mathbf{c}`$) for the primary
segment as:
``` math
\mathbf{c} = \begin{bmatrix}
\sin\psi \cos(18^\circ) \\
\sin\psi \sin(18^\circ) \\
\cos\psi
\end{bmatrix}
```
This spatial deviation tilts the calcite crystal lattice layers.
Consequently, the lateral crystal growth rate vector $`\mathbf{G}`$ is
no longer isotropic within the horizontal plane. The growth rate tensor
expands outward as a function of the local lattice orientation:
``` math
\mathbf{G}(\theta) = G_0 \left(1 + \epsilon \cos(\theta - \psi)\right)
```
where $`G_0`$ is the baseline biomineralization rate and $`\epsilon`$ is
the anisotropy coefficient of calcite precipitation along the
$`\langle 11\bar{2}0 \rangle`$ $`a`$-axes.

## A.3 Solving the Compromise Boundary Condition

When two adjacent segments with conflicting lattice tilts ($`\psi_1`$
and $`\psi_2`$) nucleate and expand simultaneously, their growth fronts
meet along a shared boundary. The position of this suture line over time
is governed by the vector condition that the relative velocity of the
growth front intersection must be zero along the normal to the suture
interface.

Let the actual suture line be defined by a line passing through the
origin at a modified angle $`\theta_{\text{skew}}`$. By applying the law
of sines to the triangle formed by the origin and the advanced growth
fronts of the two adjacent segments, we establish the boundary balance:
``` math
\frac{\sin(\theta_{\text{skew}})}{\sin(\alpha - \theta_{\text{skew}})} = \frac{\|\mathbf{G}_2\|}{\|\mathbf{G}_1\|}
```
Because the segments are crystallographically identical but mirrored
across the symmetry axis, the ratio of their growth vectors reduces to
$`1/\cos\psi`$. Expanding the trigonometric terms via sum-and-difference
identities yields:
``` math
\frac{\sin(\theta_{\text{skew}})}{\sin\alpha \cos\theta_{\text{skew}} - \cos\alpha \sin\theta_{\text{skew}}} = \frac{1}{\cos\psi}
```
Dividing the left side numerator and denominator by
$`\sin\theta_{\text{skew}}`$ to isolate the cotangent functions:
``` math
\frac{1}{\sin(36^\circ)\cot(\theta_{\text{skew}}) - \cos(36^\circ)} = \frac{1}{\cos\psi}
```

## A.4 Final Algebraic Isolation of $`\theta_{\text{skew}}`$

Cross-multiplying the terms yields:
``` math
\cos\psi = \sin(36^\circ)\cot(\theta_{\text{skew}}) - \cos(36^\circ)
```
Rearranging to isolate the cotangent of the skew angle:
``` math
\begin{aligned}
\sin(36^\circ)\cot(\theta_{\text{skew}}) &= \cos(36^\circ) + \cos\psi \\
\cot(\theta_{\text{skew}}) &= \frac{\cos(36^\circ) + \cos\psi}{\sin(36^\circ)}
\end{aligned}
```
Inverting the expression to find the tangent function:
``` math
\tan(\theta_{\text{skew}}) = \frac{\sin(36^\circ)}{\cos(36^\circ) + \cos\psi}
```
Taking the arctangent of both sides yields the structural equation for
the suture obliquity:
``` math
\theta_{\text{skew}} = \arctan\left(\frac{\sin(36^\circ)}{\cos(36^\circ) + \cos\psi}\right)
```
This confirms that the clockwise rotation of the sutures is a direct,
predictable function of the biogenic lattice tilt $`\psi`$ required to
transition the flat pentalith segments into a curved 3D regular solid.

### A.4 Machine-Checked Lean 4 Verification

The pure-mathematics identities used in Section 2 and Appendix A.3 are formalized and machine-checked in Lean 4 (`leanprover/lean4:v4.30.0` with Mathlib `v4.30.0`) in the companion repository `BenFrohman/braarudosphaera-math-lean` (`Braarudosphaera_math.lean` and `Semantics.lean`), with zero `sorry` and only the three standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Only the following seven pure-mathematics statements are formalized; no physical, crystallographic, hydrodynamic, or biological claims are certified by the Lean kernel:

1. For any natural numbers $V, E, F$ satisfying $V - E + F = 2$, $2E = 5F$, and $3V = 5F$, we have $F = 12$, $E = 30$, and $V = 20$.
2. The golden ratio $\phi = (1 + \sqrt{5})/2$ satisfies $\phi^2 = \phi + 1$.
3. $\cos(\pi/5) = \phi/2$ (equivalently $\cos 36^\circ = \phi/2$).
4. For any real angles $\alpha, \theta, \psi$ with $\sin\alpha\cos\theta - \cos\alpha\sin\theta \neq 0$, $\cos\psi \neq 0$, $\cos\theta \neq 0$, and $\cos\alpha + \cos\psi \neq 0$, the identity $\sin\theta / (\sin\alpha\cos\theta - \cos\alpha\sin\theta) = 1/\cos\psi$ implies $\tan\theta = \sin\alpha / (\cos\alpha + \cos\psi)$.
5. Specializing to $\alpha = \pi/5$ ($36^\circ$), under the corresponding nonzero-denominator conditions, $\sin\theta / (\sin(\pi/5)\cos\theta - \cos(\pi/5)\sin\theta) = 1/\cos\psi$ implies $\tan\theta = \sin(\pi/5) / (\cos(\pi/5) + \cos\psi)$.
6. At zero tilt ($\psi = 0$), $\sin(\pi/5) / (\cos(\pi/5) + 1) = \tan(\pi/10)$.
7. For any $\theta \in (-\pi/2, \pi/2)$, $\tan\theta = \sin(\pi/5) / (\cos(\pi/5) + \cos 0)$ holds if and only if $\theta = \pi/10$ ($18^\circ$).

The equivalence between these seven statements and the formalized theorems in `Braarudosphaera_math.lean` is locked by `intended_correspondence` in `Semantics.lean` and verified by the repository Truth Gate workflow.

<div class="thebibliography">

9 Deflandre, G. (1947). *Braarudosphaera* nov. gen. type d’une famille
nouvelle de Coccolithophoridés actuels à nannoliathes pentagonaux.
*Comptes Rendus de l’Académie des Sciences*, 225, 439–441. Larsen, S. H.
(2018). Geometry of *Braarudosphaera bigelowii* (Prymnesiophyceae)
nannoliths. *Phycologia*, 57(6), 705–707.
[doi:10.2216/18-17.1](https://doi.org/10.2216/18-17.1) Kameo, K., &
Furukawa, K. (2007). Analysis of crystallographic directions in
*Florisphaera profunda* and *Braarudosphaera bigelowii*. *Journal of
Nannoplankton Research*, 29(1), 16–21. Wikipedia contributors. (2026).
*Braarudosphaera*. *Wikipedia, The Free Encyclopedia*.

</div>
