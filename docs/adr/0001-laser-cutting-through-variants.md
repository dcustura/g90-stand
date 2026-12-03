# Laser cutting is a second process, carried by Variants

The stand was designed for printing, but every Part is a flat Profile extruded by its thickness, so it can also be laser cut from sheet stock. We keep one Design for both processes: cut Variants (`estimated cut`, `measured cut`) set `part_t = base_t` to the sheet's measured thickness, set the corner reliefs to 0, and set `bed` and `density` for the laser and the sheet. `make FORMAT=dxf` renders the same Layout and Test Pieces with a hidden `flat` flag, so each Part draws its Profile instead of its solid.

## Considered options

- **A separate cut Design.** Rejected: it would duplicate the geometry and its asserts, and the two would drift apart.
- **A `process` Parameter.** Rejected: the differences are just Parameter values, which is what Variants are for.
- **Projecting the 3D Layout in the export rule.** Rejected: it depends on a cut height landing inside every Part, and it moves knowledge of the geometry into `tools/exports.py`.

## Consequences

- Every Variant exports in every format, so there are useless 3MF files for cut Variants and DXF files for print Variants. That's harmless, and it keeps `tools/exports.py` free of per-Variant filters.
- Kerf is set in the laser software; the DXF stays at nominal size, and `joint_fit` remains the deliberate Fit on top of the sheet's measured thickness.
- Only laser cutting is supported. A CNC router would need dogbone reliefs at every inside corner, sized to the bit, including in the halving slots.
