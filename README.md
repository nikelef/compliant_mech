# Pull-to-contract mechanism

The November 29, 2026 prototype has six flexure cells with different neck
lengths. The unloaded assembly measures 154 × 57 × 5 mm.

![Length-graded prototype with details of the first and last cells](artifacts/length-graded/prototype.png)

## Open the November 29 model

- Open the [two-material 3MF assembly](artifacts/length-graded/mechanism.3mf)
  in a 3MF viewer or slicer.
- Edit the [OpenSCAD model](cad/length_graded_flexure.scad) with the project
  folders in place. Set `pose` to `unloaded`, `before` or `after` to inspect
  the mechanism at rest, before the first snap or after the last.
- Review the [force and spacing data](artifacts/length-graded/force-spacing.csv),
  [model results](artifacts/length-graded/verification.json) and
  [mesh checks](artifacts/length-graded/mesh-verification.json).

## Explore the earlier width-graded design

After downloading or cloning the repository, open
[`artifacts/pull-to-contract-viewer.html`](artifacts/pull-to-contract-viewer.html)
in a browser to step through the six snaps. The [video](artifacts/slim-staged-animation.mp4)
and [Blender scene](artifacts/slim-staged-mechanism.blend) show the same
width-graded design. Open the scene directly in Blender 4.5 LTS and press
**Space** to play.

[Design notes](DESIGN.md) compare the two designs and explain the limits of
the simulation. The force predictions have not been validated experimentally.
The portable Blender installation used by `Open-Blender.cmd` and the Python
generators referenced in the notes are absent from this snapshot.
