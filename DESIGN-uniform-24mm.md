# Larger contraction within the existing dimensions

The current design has **six permanently connected snap cells in series**.
It keeps the unloaded body at **154 mm along the pull × 57 mm transverse ×
24 mm thick**. The two external grip-hole centres remain 135 mm apart when
unloaded. There are no latches, detachable springs, opening connections or pins
in the mechanism.

The reduced model predicts **24.11 mm of total contraction at about 1.04 N
outward at each grip**, compared with the preceding design's 3.10 mm. This is
about **7.77 times the previous negative travel**. The exported CAD is a
preliminary connected layout, not an FEA-validated or experimentally calibrated
mechanism.

| Quantity | Previous single cell | Current six cells |
|---|---:|---:|
| Unloaded external body envelope | 154 × 57 × 24 mm | 154 × 57 × 24 mm |
| Unloaded grip spacing | 135.00 mm | 135.00 mm |
| Grip spacing immediately before snap | 156.95 mm | 233.35 mm |
| Grip spacing immediately after snap | 153.85 mm | 209.24 mm |
| Total inward change at snap | 3.103 mm | 24.108 mm |
| Outward force at each external grip | 2.00 N | 1.038 N |

**The retained dimensions are the unloaded dimensions.** The new mechanism
first extends substantially while storing energy, then contracts during its
snap. It does not shrink below the initial 135 mm grip spacing, and its loaded
body does not stay inside a 154 mm long box. Maximizing the snap jump within a
fixed unloaded envelope is different from limiting the entire operating
envelope.

## What changed

The long rigid reaches are replaced by repeated active cells. Each contributes
about 4.018 mm of contraction. All six experience the same axial force in a
series assembly. Their displacements add, while their forces do not add.

Each cell retains the five-branch topology:

| Branch | Element | Role |
|---|---|---|
| Aᵢ–Bᵢ | Two parallel folded leaf chains | Store elastic energy |
| Cᵢ–Dᵢ | Matching folded leaf chains | Store energy in the second branch |
| Aᵢ–Cᵢ | Permanently attached curved strip | Soft in bending, stiff when straight |
| Bᵢ–Dᵢ | Matching curved strip | Carry more load after the snap |
| Cᵢ–Bᵢ | Two-strut arch with four flexure necks | Invert when the stable state ends |

Dᵢ is rigidly joined to Aᵢ₊₁. The external loads act at the first A and final
D. Initially Cᵢ is left of Bᵢ, which makes outward pulling compress the arch
internally. Its apex then passes to the left of Cᵢ during inversion. A simple
arch placed in series between two tensile springs would have different
behavior.

The spring and ribbon branches are in the upper plane, 14–24 mm above the
base. The arches and frames occupy the lower 0–10 mm plane, with a 4 mm gap.
C's vertical connection is offset from the free ribbon flank. Shorter frame
backs and narrower apex bridges avoid connecting an apex to its neighbor's
frame by accident. The lower clearance opening under A keeps a grip pin from
engaging the underlying frame.

The four hinge necks per cell are lengthened from 2 to 6 mm. Each spring chain
has two 10.5 mm free bending legs with 2 mm turning caps, rather than the old
eight 9 mm legs. Curved strips use rounded U loops with a semicircular cap,
instead of a sinusoidal bow. Tapered end leads leave the loop flanks exposed.

## Nominal cell targets

| Parameter | Value |
|---|---:|
| Unloaded port spacing per cell | 22.50 mm |
| Each outer spring's unloaded span | 13.75 mm |
| Each outer spring's effective axial stiffness | 0.14350 N/mm |
| Each bypass's unloaded total chord / straight contour | 8.75 / 19.3366 mm |
| Rigid lead at each end of a bypass | 2.00 mm |
| Active curved strip's unloaded chord / contour | 4.75 / 15.3366 mm |
| Ribbon bending / axial tangent stiffness | 0.002 / 4.8903 N/mm |
| Arch half-height / initial offset | 20 / 5 mm |
| Each arch strut's effective axial stiffness | 8.3931 N/mm |
| Each hinge's rotational stiffness | 1.0667 N mm/rad |
| Leaf / hinge / curved strip width | 1.0346 / 0.8 / 0.5 mm |
| Strut body width / section depth | 3 / 10 mm |
| Frame width / back offset | 8 / 11.2 mm |

The geometry estimates use the previous assumed modulus of 15 MPa. For two
parallel chains of N bending legs, the outer spring estimate is
k ≈ 24 E I/(N l³), where I = depth × leaf_width³/12. Here N = 2 and l = 10.5 mm.
For a neck, the rotation estimate is kθ ≈ E I/hinge_length. Strut axial
compliance includes the two necks and the thicker central body in series.

At the snap each outer spring's load drops from 1.019 to 0.234 N, while each
ribbon's load rises from 0.0186 to 0.804 N. Ribbon force and energy are
continuous at straightening. The stiffness changes without removing or
reattaching a link.

For each cell, the port spacing is Lᵢ = 2sᵢ − uᵢ, where uᵢ = Bᵢ − Cᵢ. The
nominal values change from s = 20.8541 and u = +2.8161 mm to s = 15.3773 and
u = −4.1194 mm. Summing the six cells gives the 24.108 mm contraction.

## What “maximum” means here

This is the **best result found in a bounded design family**, not a proof of
the absolute maximum for every compliant mechanism. Dimensions alone do not
determine a finite useful maximum: material strain, minimum features, allowable
load, manufacturing tolerances and operating extension also need limits.

The search retains the previous material assumption, the 40 mm arch anchor
separation, the 135 mm unloaded grip spacing and the 154 × 57 × 24 mm body
envelope. It varies cell count, leaf count and width, turning-cap width, arch
offset, hinge length and strut body width. Pull thresholds from 0.75 to 10 N
per grip are permitted in the force-variable search.

The screens include a nominal 10% leaf and hinge strain estimate, an 11%
curved-strip flattening estimate, minimum frame and folded-cap clearances,
and a minimum 3 mm strut body width. These are provisional **design budgets**,
not measured elastic or fatigue limits for a selected material. In particular,
the estimate is not a geometrically nonlinear stress calculation.

Each ribbon retains slack through the snap even with independent ±5% changes
in spring and strut stiffness and a −2% change in active ribbon contour. A
further 0.25 mm contour reserve is included. The nominal 2 N search used
8,303 sampled candidates; the force-variable search used 92,592, followed by
a 31,680-candidate numerical-boundary check. Search reports record the selected design and
the best result for each tested cell count.

Allowing larger forces did not improve the selected result by increasing the
load. Longer hinges and thinner leaves instead give more useful contraction
at a lower threshold. A 2 N alternative with 19.55 mm modeled contraction is
retained in `artifacts/travel-optimization.json`.

## Verification and limits

The model uses three independent axial coordinates per cell. In world
coordinates, the six-cell assembly has 18 independent coordinates, with a
single external load term at its final end. Verification checks force balance,
the full Hessian, energy change, direct energy minimization and a stable mixed
state with only one inverted cell. The single-cell checks also compare analytic
gradients and Hessians against finite differences.

The nominal contracted assembly has positive stiffness in all modeled modes.
At the forward snap, its lowest stiffness tends to zero. Direct energy
minimization just above the fold settles into the contracted state with every
branch retained. Smooth stable portions have positive compliance; contraction
occurs during the jump.

Total potential energy decreases by about 19.50 mJ during the snap. Stored
elastic energy decreases by about 44.52 mJ: approximately 25.02 mJ does work
against the outward pull, with the remainder available for motion and
dissipation.

All 27 tested stiffness and active-contour combinations retain contraction;
the smallest modeled total jump is 13.50 mm. Axial packing screens on the
nominal branches from zero force to 1.30 N, including unloading, give minimum
arch/frame clearance of 0.646 mm and folded-cap clearance of 1.615 mm. These
are checks of selected geometric separations, not a comprehensive deformed
solid contact calculation.

The unloaded STL is a single connected, watertight body. Its measured mesh
envelope is exactly 154 × 57 × 24 mm. This verifies connectivity and size,
not stiffness or travel. Other CAD poses use model node coordinates and are
illustrations, not computed deformed solids.

The model assumes guided axial motion and rigid frames, arms and leads.
Continuum bending, the attachment regions, frame compliance, rotations,
out-of-plane modes, material nonlinearity and loading-machine stiffness need
nonlinear FEA and prototype tests. The forces and strokes must be calibrated
for the actual material. The mechanism requires force control with movable
grips to demonstrate the contraction; prescribing monotonically increasing
grip separation suppresses that measured motion.

Identical model cells snap together. Real cells can snap one at a time as their
thresholds differ. The total contraction is then distributed among several
jumps. The display's centered motion and timing are schematic.

After unloading, the model remains inverted at about 192.51 mm total port
spacing. It has a mathematical reverse transition near −0.89 N per grip.
That inward-force reset lies outside the CAD clearance range verified here;
fold contact during reset needs separate checking. No joint is detached or
reassembled for the model's return transition.

## View and reproduce

- `artifacts/pull-to-contract-viewer.html`: offline animation. Select **Pull &
  snap** to see the initial extension and inward jump. **Replay** repeats the
  display rather than physically resetting a mechanism.
- `artifacts/connected-mechanism.png`: both loaded states and force/spacing
  curves.
- `cad/connected_flexure_concept.scad`: editable monolithic layout.
- `artifacts/connected-flexure-concept.stl`: unloaded mesh.
- `artifacts/connected-verification.json`: model verification.
- `artifacts/connected-mesh-verification.json`: mesh size and connectivity.
- `artifacts/travel-optimization.json`: bounded search and alternatives.

Run `python connected_snap.py` to regenerate the current report, figures, CSV
and CAD parameters from the selected search result. `series_snap.py` assembles
the model; `connected_snap.py` contains the single-cell elastic law. To repeat
the searches, run `python optimize_travel.py`, `python search_force_travel.py`,
then `python connected_snap.py`. NumPy, SciPy and Matplotlib are required.

Export the mesh in OpenSCAD with `show_labels=false` and
`show_force_arrows=false` so that floating annotation solids are excluded.
Changing `pose` to `before` or `after` shows illustrative loaded coordinates.

Animation code checks cover 320, 360, 480 and 736 px widths, including initial
extension, inward motion at snap, attached arches, equal axial and transverse
scales, replay and reduced motion. No live browser layout check was available.

The older `pull_to_contract.py` and `visuals/pull-to-contract.html` describe the
superseded latch concept. The preceding connected single-cell verification is
preserved in `artifacts/connected-baseline-verification.json`.

## Physical basis

Force-induced contraction between metastable states is analyzed by
[Nicolaou and Motter (2012)](https://arxiv.org/abs/1207.2185). The distinction
between a finite contraction transition and continuous unstable negative
compliance is discussed by
[Nicolaou, Jiang and Motter (2024)](https://www.nature.com/articles/s41467-024-52853-x).
Those sources support the physical principle. The geometry and numerical
results here come from the accompanying reduced model.
