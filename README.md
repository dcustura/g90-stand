# G90 stand

![The G90 stand: two Rails and the Cross slotted together on the Base](docs/g90-stand-assembly.png)

A flat-pack, 3D-printed stand that holds a Xiegu G90 upright for portable operation: the radio stands on the ends of its rear handles, control panel up. The 90° UHF elbow on the SO-239 and the Powerpole DC plug hang into the channel between the Rails and run outward under the handles, so the radio sits as low as those plugs allow (the rear panel is about 47 mm above the table). A Base under the channel keeps stones and bumps in an uneven surface away from the plugs.

Three flat Parts slot and snap together, with no tools or fasteners:

- **Rail** (print 2): carries the handle ends and grips the handles from outside.
- **Cross** (print 1): crosses both Rails and grips the wide faces of the body. Its ends step down past the Base and stand on the table as feet.
- **Base** (print 1): a 3 mm strip under the channel. The Rails' tabs snap into its slots, so the stand lifts as one piece; the Cross's tab drops into its centre slot and is trapped there by the Rails.

Every Part has `G90` sunk into it (up one finger of the Rail and of the Cross, and on the Base), so it can't be mixed up with a stand for another radio; `design_label` sets the text. The Base also says `TOP` on its top face.

To assemble, lay the Base down, `TOP` up, and stand the Cross in its centre slot, then press both Rails down onto the Cross until their tabs click into the Base. To take it apart, pull the Rails firmly up out of the Base.

## Building

![The Layout: one Rail, the Cross and the Base. Print the Rail twice.](docs/g90-stand-layout.png)

_The Layout: one Rail, the Cross and the Base. Print the Rail twice._

`make` renders the Layout (one Rail, the Cross and the Base) and the Test Pieces into `build/`. Print the Rail twice.

Print the Test Pieces first:

- `joint`: push the two pieces together to check `joint_fit`.
- `handle_grip`: try it on a real handle to check `finger_fit` and the support height, and that the 7 mm `G90` on the finger reads clearly.
- `base_snap`: push the Rail tab into its Base piece until it clicks, then pull it out again; tune `snap_bite` and `snap_hold_angle` if it is too loose or too stiff. Push the Cross tab into the other Base piece to check `joint_fit`, and that the Cross notch clears the Base edge.

## Measurements

The Counterpart Parameters are measured on a real G90 with the plugs in use: an SO-239 elbow (20 mm across, reaching 43 mm below the panel) and a Powerpole DC plug whose lead bends sideways. The grounding knob is only cleared; no ground lead runs through the stand. With a different elbow or DC plug, re-measure `so239_x`, `so239_y`, `elbow_drop`, `elbow_d`, `dc_x`, `dc_y`, `dc_drop`, `dc_d` and `dc_lead_d`. The rear panel height follows from the plugs. If a plug's run can't pass under its handle, or a plug doesn't fit the channel, an assert says so.
