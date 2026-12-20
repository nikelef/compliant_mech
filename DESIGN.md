# Thin, staged pull-to-contract mechanism

## Length-graded prototype

This revision prioritizes six distinguishable contractions and a clear path
for fixture pins. All six cells use a 0.80 mm polymer neck. From left to
right, the neck lengths are 7.10, 6.60, 6.15, 5.70, 5.30 and 4.90 mm.
The longer necks snap first in the reduced model. Each folded leaf is
1.10 mm wide. Each cell has its own curved bypass length so it can still
carry load after inversion. The unloaded body measures 154 × 57 × 5 mm.

![Unloaded assembly and the first and last flexure necks](artifacts/length-graded/prototype.png)

The orange circles mark the outboard pin locations. The two details show
the upper strut of the first and last lower-plane arches at the same scale.

| Force-controlled model | Width-graded | Length-graded |
|---|---:|---:|
| Force at the first and last snap, per grip | 0.198–0.217 N | 0.186–0.233 N |
| Smallest force increment between successive snaps | 3.63 mN | 8.88 mN |
| Contraction in one snap | 3.44–4.59 mm | 3.65–3.91 mm |
| Extension needed to reach the first snap | 92.06 mm | 72.73 mm |
| Sum of the six inward jumps | 24.10 mm | 22.83 mm |
| Extension between jumps | 6.71 mm | 13.45 mm |
| **Net contraction from just before the first snap to just after the last** | **17.40 mm** | **9.38 mm** |

The wider force band gives the assembly more room to extend between events.
The width-graded version provides more net travel. The length-graded version
provides more even steps and greater separation between their thresholds.
[Force and travel comparison](artifacts/length-graded/comparison.png)

**Tolerance check.** Each cell was evaluated at all 16 combinations of
±0.010 mm neck width, leaf width and arch offset, and ±0.025 mm neck
length. The narrowest gap between adjacent cells' sampled force ranges
was 0.89 mN for the revision. The original ranges overlapped by up to
4.79 mN. This calculation assumes matched necks and branches within each
cell and a uniform polymer modulus of 15 MPa. A separate check varied
outer-spring and strut stiffness independently by ±5% and shortened the
active bypass contour by 2%. The smallest calculated bypass slack at the
forward fold was 0.254 mm.

Each staged equilibrium passed the force-balance and stability checks.
An unconstrained numerical relaxation just above the first threshold inverted
three cells. Hardware sequencing still depends on dynamics and damping.
The first prototype test is a slow force ramp with a load cell and a video
of all six arches, recording the force and grip position at each inversion.

**Fixture mounting.** Use the two new outboard bores for through-pins.
Their unloaded pitch is 149 mm. The original 135 mm pair remains available
for shallow engagement from the upper face. A through-pin at the original
left hole intersects the moving lower frame during loading. For 1.8 mm
shanks in the new 2 mm bores, the calculated lower-plane clearance is at
least 1.65 mm across 115 nominal loading states. The two mounting pitches
give the same travel in the rigid-carrier model. The outboard pin spacing
goes from 221.73 mm just before the first snap to 212.36 mm just after the
sixth. Both pitches are recorded in the [force and spacing CSV](artifacts/length-graded/force-spacing.csv).

Open the [two-material 3MF](artifacts/length-graded/mechanism.3mf) or the
[parametric OpenSCAD model](cad/length_graded_flexure.scad). The CAD can
display the unloaded, first pre-snap and final post-snap poses. See the
[model results](artifacts/length-graded/verification.json) and
[mesh checks](artifacts/length-graded/mesh-verification.json).
Run `python length_graded.py` to reproduce the force and tolerance results.
Add `--openscad "C:/Program Files/OpenSCAD/openscad.com"` to rebuild the 3MF.

## Width-graded design and animation

The width-graded concept keeps the **154 × 57 mm unloaded plan dimensions** and
reduces overall thickness from **24 to 5 mm**. It uses six permanently connected
cells with different flexure-neck widths. Silver identifies the proposed
aluminum carriers; blue identifies the flexible polymer. Permanent bonded or
overmolded connections join the two materials. There are no releasing parts.

This is a preliminary hybrid design and a model-driven Blender animation.
Material selection, load calibration, continuum deformation, contact, bonding,
and transient sequencing have not been validated by FEA or a prototype.

## Open the product preview

- Double-click [Open-Blender.cmd](Open-Blender.cmd), then press **Space** to play.
  Portable Blender **4.5.14 LTS** is already installed in `.tools/blender/`.
  No administrator rights are needed. Animation playback needs no Python
  auto-execution. The timeline marks each intended snap.
- [Rendered animation](artifacts/slim-staged-animation.mp4): 1200 × 650,
  84 frames, 8 fps, 10.5 seconds. Timing is illustrative.
- [Editable Blender scene](artifacts/slim-staged-mechanism.blend).
- [Offline interactive viewer](artifacts/pull-to-contract-viewer.html).
- [Unloaded Blender view](artifacts/slim-blender-unloaded.png),
  [before the first snap](artifacts/slim-blender-first-snap-before.png), and
  [after the last snap](artifacts/slim-blender-last-snap-after.png).
- [CAD source](cad/slim_staged_flexure.scad),
  [STL with two named material solids](artifacts/slim-staged-materials.stl), and
  [3MF assembly with material assignments](artifacts/slim-staged-materials.3mf).
- [ParaView material scene](artifacts/slim-staged-materials.pvsm): use
  **File > Load State** for the exact silver/blue palette and named legend.
  Direct opening of the new STL in installed ParaView 6.1 automatically
  colors its two `STLSolidLabeling` values. RGB colors are stored in the state.
  [Material file instructions](artifacts/MATERIALS-README.md) explain printing
  and assigning actual feedstocks. [Separate aluminum](artifacts/slim-staged-aluminum.stl)
  and [polymer](artifacts/slim-staged-polymer.stl) STLs use matching coordinates.

The portable archive came from the
[official Blender release directory](https://download.blender.org/release/Blender4.5/).
Its SHA-256 matches Blender's published checksum; the local install record is
[installation.json](.tools/blender/installation.json).

## Materials and finer geometry

| Part | Display color | Proposed material / modeling assumption |
|---|---|---|
| Frames, carrier arms, vertical bridges, grip tabs, bypass end leads | Silver | Aluminum; idealized rigid in the reduced model |
| Snap struts including their necks, folded leaves and turning caps, curved bypass strips | Blue | Flexible polymer; assumed modulus 15 MPa |
| Material interfaces | Same colors as their adjoining parts | Permanent bonds / overmolding; joint stiffness not modeled |

Previously the colors identified functions, rather than distinct materials.
The new materials are a proposed hybrid construction. The polymer has not been
specified as a particular grade; the 15 MPa modulus is an assumption, so the
predicted forces are provisional.

Each active plane is now **2 mm deep**, with a **1 mm gap** between planes:
the lower plane occupies 0–2 mm, and the upper plane 3–5 mm. The metal frame
width decreases from 8 to 4 mm, and carrier-arm width from 3.2 to 2.4 mm.
Polymer leaf width remains approximately 1.035 mm, and bypass-strip width
0.5 mm. The four necks in each arch are 6 mm long. Body width is 3 mm.

Thickness is a design variable, not a fixed requirement of the operating
principle. Reducing section depth from 10 to 2 mm scales the polymer's
in-plane beam estimates approximately by 0.2. The nominal load therefore
decreases as well. These dimensions are a starting point for a finer
appearance; a requested load, travel and material would determine the final
sections. The thin version still needs checks for out-of-plane motion.

## Do the arcs snap together?

The previous identical cells have the same ideal static snap threshold, so
their symmetric nominal animation snaps them together. They also admit mixed
stable states; imperfections can separate their snaps. Each cell's paired
inclined struts constitute its snap arch. The curved bypass strips are
permanently attached links; their straightening increases stiffness without
disconnecting them.

Varying **flexure-neck width** changes both hinge rotational stiffness
(`kθ ∝ width³`) and strut axial stiffness. Width here is the narrow in-plane
dimension, while all cells retain the same 2 mm section depth. The model
recalculates both stiffnesses rather than scaling only the threshold.

| Cell / intended snap order | Neck width (mm) | Force at each end (N) | Contraction at its snap (mm) |
|---|---:|---:|---:|
| 1 | 0.760 | 0.19844 | 3.437 |
| 2 | 0.776 | 0.20212 | 3.670 |
| 3 | 0.792 | 0.20578 | 3.902 |
| 4 | 0.808 | 0.20943 | 4.134 |
| 5 | 0.824 | 0.21307 | 4.364 |
| 6 | 0.840 | 0.21670 | 4.594 |

The six jumps add to **24.101 mm**. There is **6.705 mm of extension between
events**, giving **17.396 mm net contraction** over the first-to-last snap
force band. Grip spacing changes from **227.056 mm immediately before the
first snap** to **209.660 mm after the sixth**. The unloaded grip spacing is
135 mm: the mechanism first extends, stores energy, then contracts during
its snap transitions. It remains longer than its unloaded state afterward.
The 154 mm length describes the unloaded body, rather than its full motion
envelope.

[Force / travel and individual jumps](artifacts/slim-staged-force-travel.png)
show the calculated loading path. Full values are in the
[verification report](artifacts/slim-staged-verification.json) and
[force-spacing CSV](artifacts/slim-staged-force-spacing.csv).

## Why this gives steps rather than perfectly smooth contraction

Grading the widths can produce several smaller jumps. It does not eliminate
snap instability. On a stable branch of a passive, force-controlled elastic
system, the potential is `U(q) − F L(q)`, and its equilibrium Hessian `H` is
positive definite. Differentiating equilibrium gives
`dL/dF = (∇L)ᵀ H⁻¹ (∇L) ≥ 0`. Thus the stable smooth portions extend under
increasing conjugate tensile load. Contraction occurs during transitions
between metastable states.

The six-stage path is an **intended quasi-static sequence**. All its mixed
equilibria pass force balance and local stability checks. However, an
unconstrained whole-assembly energy minimizer reaches the all-inverted basin
just above the first threshold. Optimization steps are not physical dynamics,
but this demonstrates that stable intermediate stages alone do not prove
that the product will visit them. A real snap can transfer energy to its
neighbors and cause an avalanche. The small 0.016 mm width differences are
also sensitive to manufacturing variation.

Polymer damping, larger threshold margins, and transient FEA / experiments
would be needed to establish reliable separate events. More, smaller cells
could reduce the individual jump size in a future redesign. Damping can slow
the motion during a snap, but does not create a stable branch with smooth
negative compliance under the same pure force loading.

The general metastable contraction principle is discussed in
[Nicolaou and Motter, *Mechanical metamaterials with negative compressibility transitions*](https://arxiv.org/abs/1207.2185).
The particular geometry and force values here are this project's reduced-model
calculations, not results taken from that paper.

## What the Blender simulation includes

The editable scene contains **198 material-assigned mechanism components**.
The reduced-model loading states are baked into 122 poses, using ordinary
transform keyframes and shape keys. Leaf legs bend schematically, with
constant-length turning-cap spans. Curved bypasses straighten, the paired
arches invert, and both external force arrows continue to point outward.
All component connections stay attached.

It renders the intended staged sequence, with interpolated snap poses.
It does **not** solve the continuum elasticity, contact, material damping,
inertia, or metal-polymer bonds. Blender's workbench renderer supplies the
images; it does not provide the force predictions. Treat this as a product
concept animation pending physical validation.

## Verification and reproduction

- The 18-coordinate, nonidentical assembly passes equilibrium force balance,
  local Hessian stability checks, energy accounting, finite-difference
  derivative checks and independent relaxation of each snapping cell.
- Nominal axial packing screens pass on the modeled loading path. Minimum
  screened frame clearance is 2.700 mm and leaf-cap clearance is 1.750 mm.
  These screens do not certify every possible surface contact or reset path.
- The exported CAD is watertight and has **one connected component** with
  measured unloaded envelope **154 × 57 × 5 mm**. See
  [mesh verification](artifacts/slim-mesh-verification.json).
  This check refers to the fused reference `slim-staged-mechanism.stl`.
  The material exports partition that body: the metal region is retained,
  while polymer is clipped against it to avoid assigning two materials to
  one volume. Both regional meshes are independently watertight; their
  closed components join through permanent material interfaces. The sum
  of exported region volumes agrees with the fused reference to about
  0.002 mm³ (STL rounding). Their 3MF reimport preserves units and geometry.
  [Material verification](artifacts/slim-materials-manifest.json) and
  [ParaView state reload](artifacts/paraview-material-state-verification.json)
  record those checks. Printer feedstocks and processes require actual mapping.
- Blender's evaluated grip coordinates and arch inversion counts are compared
  with every baked pose. The MP4 is opened with Blender's decoder and checked
  for size, frames and frame rate. See
  [playback verification](artifacts/blender-playback-verification.json).
- Slider, replay, pause, six contraction events and reduced-motion behavior
  pass mocked-DOM checks at 320, 360, 480 and 736 px. Live browser visual QA
  was unavailable. See [viewer verification](artifacts/slim-visual-verification.json).

Recalculate the reduced model with `python slim_staged.py`. Rebuild the scene
with portable Blender, `--background --factory-startup --python
create_blender_scene.py -- --render-preview`. Render the saved scene using
`--background artifacts/slim-staged-mechanism.blend --python
render_blender_animation.py`. OpenSCAD exports
`cad/slim_staged_flexure.scad`. The uniform 24 mm-thick baseline and its
artifacts are preserved in [DESIGN-uniform-24mm.md](DESIGN-uniform-24mm.md).
