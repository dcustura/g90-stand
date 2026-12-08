# OpenSCAD Projects

The language for designing parametric 3D-printable objects in OpenSCAD, from source file to print.

## Language

### Source

**Project**:
The home of one physical thing being made: one or more Designs plus what surrounds them.
_Avoid_: Repo, folder, thing

**Design**:
One OpenSCAD source file that defines one or more Parts and owns its Variants.
_Avoid_: Model, source, scad file

**Library**:
Reusable OpenSCAD code shared across Projects, with no Parts of its own.
_Avoid_: Utils, helpers, lib

**Parameter**:
A named value of a Design that is meant to be adjusted, exposed in the Customizer and set by a Variant. Derived values are not Parameters.
_Avoid_: Setting, variable, option

**Variant**:
A named set of Parameter values for a Design; one Variant applies to all of the Design's Parts.
_Avoid_: Preset, parameter set

### Geometry

**Part**:
One single solid, printable as a separate piece. A Design may call for several identical copies of a Part; the Layout holds one of each, the Plate holds the copies.
_Avoid_: Model, piece, component

**Base**:
A flat Part the rest of a stand rests on, closing off from below the space where Counterparts hang near the ground.
_Avoid_: Plate, floor, bottom plate

**Counterpart**:
A non-printed object a Part must Fit against, such as a mast section, a circuit board or a screw. Described by Parameters, so it can differ between Variants; a Design may have several.
_Avoid_: Host, mount, fixture, hardware, target

**Keep-out Zone**:
A region no Part may enter, around a Counterpart or the path it needs, such as a plug, cable or adapter. Shown in the Assembly.
_Avoid_: Clearance zone, no-go area

**Assembly**:
A Design's Parts shown in their final, mated positions together with stand-ins for their Counterparts, used to review Fit and test the Design. Never exported or printed.
_Avoid_: Assembled view, both, preview

**Layout**:
All of a Design's Parts placed side by side, without overlapping; the arrangement an Export contains. One per Design. Each Part fits the print bed, but the Layout as a whole need not: the slicer spreads it over Plates. Print orientation is left to the slicer.
_Avoid_: Both, all, combo, set

**Test Piece**:
A small section cut from one or more Parts, printed on its own to check dimensions and Fit against the real Counterparts before printing the full Parts. A Design may have several.
_Avoid_: Coupon, sample, test print, section

**Fit**:
The deliberate gap between mating surfaces, so printed pieces slide or press together as intended.
_Avoid_: Tolerance, clearance, play

**Corner Relief**:
A small round hole through the inside corner of a slot, so the square corner of the Part that slides in can reach the end of the slot. Needed because printed inside corners come out rounded.
_Avoid_: Dog-bone, relief hole, notch

**Lead-in**:
The rounded entrance of a slot or a finger that guides the mating Part or Counterpart into place.
_Avoid_: Bevel, entry

**Chamfer**:
A small 45° bevel along a Part's outline, where its flat faces meet its outer sides, so its outer edges aren't sharp and the edge on the bed prints clean. Holes inside the outline keep sharp edges, and so do tabs and the slots they drop into, so they bear and grip over the full thickness. Slots drawn in the outline, such as the halving slots, are chamfered all round, so elephant foot can't narrow them. It leaves the Part's outline unchanged through the middle of its thickness, so it never changes a Fit. Not a Lead-in.
_Avoid_: Bevel, edge break, fillet, rounding

**Snap**:
A joint where one Part flexes past a catch on another and springs back, holding the two together until deliberately released. Its interference is set separately from Fit.
_Avoid_: Click, clip, latch, snap-fit

**Label**:
Text sunk into one face of a Part, to show how it goes into the Assembly, such as which side is up, or which Design it belongs to.
_Avoid_: Marking, engraving, inscription, text

### Output

**Export**:
The geometry file of one Design's Layout or Test Piece, rendered with one Variant. Always generated, never edited by hand.
_Avoid_: Output, model file, render

**Illustration**:
A picture of a Design shown in the README: its Assembly without Counterparts, or its Layout. Generated, never edited by hand.
_Avoid_: Screenshot, render, preview, hero image

**Plate**:
A slicer project that arranges one or more Exports on the print bed, possibly in several copies, together with print settings. Lives downstream of design; made by hand in the slicer. Never a printed Part; a flat Part underneath is a Base.
_Avoid_: Print job, bed, build plate file
