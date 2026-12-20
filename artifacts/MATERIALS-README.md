# Material-separated compliant mechanism

The unloaded assembly is 154 × 57 × 5 mm. All coordinates are in millimetres.

## See different materials in ParaView

Open **slim-staged-materials.stl**, then click **Apply**. It contains two named
STL solids, `Aluminum_Carriers` and `Flexible_Polymer`. Your installed ParaView
6.1.0 reads them as `STLSolidLabeling` values 0 and 1 and selects that array for
coloring automatically. If your current display is set to Solid Color, choose
**STLSolidLabeling** in the coloring dropdown.

The default ParaView palette uses different colors for the two IDs. To get
the exact **silver = aluminum, blue = polymer** colors and named legend, use
**File > Load State**, then select **slim-staged-materials.pvsm**. Keep the
STL beside that state file. If you move the files, choose the folder containing
them when ParaView asks where to search for the data.

Standard STL does not store standardized RGB colors or printer material
assignments. The two solid names preserve material-region identity; PVSM
stores the precise display palette. Nonstandard binary colored-STL extensions
are incompatible across readers. See the
[Library of Congress STL format description](https://loc.gov/preservation/digital/formats/fdd/fdd000505.shtml).

## Manufacture by material region

**slim-staged-materials.3mf** stores a single assembly with two material
objects, explicit millimetre units and named base-material assignments:

| Region ID | Material name | Display color | Separate STL |
|---|---|---|---|
| 0 | Aluminum carriers (proposed) | Silver, #8F99A8 | slim-staged-aluminum.stl |
| 1 | Flexible polymer (assumed E = 15 MPa) | Blue, #0866BF | slim-staged-polymer.stl |

Use the 3MF, or import both separate STLs together as parts of one assembly.
Preserve their common coordinates and use millimetres. Assign each region to
the actual manufacturing material and process. The aluminum grade, polymer
grade, print/fabrication settings and permanent bonding process are still to
be selected. A silver-colored polymer filament does not replace aluminum.
This package does not contain machine-specific print settings or G-code.

In 3MF, base-material names communicate design intent; display colors help
identify them visually. The manufacturer/printer maps the names to actual
feedstocks. Display colors alone do not control the printed material or color.
See the [3MF core specification, base materials](https://3mf.io/spec/core-v1-3-0/).

The metal region has priority at permanent interfaces. Polymer is exported
as the original polymer geometry minus the metal region, so the two materials
have no intentionally overlapping volume. Their joint surfaces remain in
contact. Each region consists of multiple closed, watertight components; the
connected hybrid assembly relies on the permanent interfaces between them.
The material separation preserves the existing outer shape and does not
validate the material behavior or bonding strength.

## Verification files

- `slim-materials-manifest.json`: part names, colors, volumes, counts, units,
  geometry checks, independent 3MF reimport and SHA-256 hashes.
- `paraview-material-export-verification.json`: actual STL material IDs,
  counts, automatic default colors and configured palette in ParaView 6.1.
- `paraview-material-state-verification.json`: fresh-process PVSM reload,
  source relinking and exact silver/blue color checks.
- `slim-paraview-materials.png`: rendered from the saved ParaView state.

The former `slim-staged-mechanism.stl` remains a fused geometry reference.
Use the new material files for distinguishing the two regions.
