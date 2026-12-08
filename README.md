# G90 stand

![The G90 stand: two Rails and the Cross slotted together on the Base, with a Fork at each end](docs/g90-stand-assembly.png)

A flat-pack, 3D-printed stand that holds a Xiegu G90 upright for portable operation: the radio stands on the ends of its rear handles, control panel up. The 90° UHF elbow on the SO-239 and the Powerpole DC plug hang into the channel between the Rails and run outward under the handles, so the radio sits as low as those plugs allow (the rear panel is about 47 mm above the table). A Base under the channel keeps stones and bumps in an uneven surface away from the plugs.

Four flat Parts slot and snap together, with no tools or fasteners:

- **Rail** (print 2): carries the handle ends. Each handle end sits in a pocket between the Lip (the Rail's web, carried out to the handle) and the finger, so it can't slide off either way. The halving joints with the Cross meet 3 mm above halfway (`joint_raise`), so the Cross slots are only 15.5 mm deep and the Cross bends less there, while the Rail keeps 15.5 mm above its slot; neither is ever thinner than `joint_min_web` (12 mm), so the Rail isn't left as a thin strip that could snap in transport.
- **Cross** (print 1): crosses both Rails and grips the wide faces of the body closely (`face_fit`), so the radio can't tilt across them. Its fingers stand 30 mm taller than the Rail's (`cross_finger_h`), so they hold the faces over 58 mm of their height. Its wings stay solid around the fingers, so they don't spread under load. Its ends step down past the Base and stand on the table as feet.
- **Base** (print 1): a 3 mm strip under the channel. The Rails' tabs snap into its slots, so the stand lifts as one piece; the Cross's tab drops into its centre slot and is trapped there by the Rails.
- **Fork** (print 2): lies flat at each end, level with the rear panel. Its two Tines run 20 mm inward along the radio's wide faces, near the ends where they hold best, so the radio's rear end can't twist or tip across them; they taper from their roots, where they bend most, to save plastic. The Tines join two arms, one outside each Rail finger; a strip along each finger's inner face closes a slot around the finger, so the Fork holds both Rail ends both ways and braces them together. An arched bridge past the fingers joins the arms and strips and sits in a notch between two jaws on each Rail. Its outer end, the grip, sticks out 8 mm past the jaws (`fork_grip`). It is held by friction only.

The outline of every Part has a 0.6 mm Chamfer on both faces (`chamfer`), so the outer edges aren't sharp and the edge on the bed prints clean; the halving slots and the Fork's slots are chamfered all round too, so elephant foot can't narrow them. Holes, tabs, the Base slots, the handle pockets and the Fork notch keep sharp edges, so they bear over the full thickness. Every Fit is unchanged.

Every Part has `G90` sunk into it (up one finger of the Rail and of the Cross, on the Base and on the Fork's grip), so it can't be mixed up with a stand for another radio; `design_label` sets the text. The Base also says `TOP` on its top face.

To assemble, lay the Base down, `TOP` up, and stand the Cross in its centre slot, then press both Rails down onto the Cross until their tabs click into the Base. Seat the radio, then slide a Fork in from each end, along the radio's width, until it stops against the Rail fingers. To take it apart, pull the Forks out, lift the radio off, then pull the Rails firmly up out of the Base.

## Building

![The Layout: one Rail, the Cross, the Base and one Fork. Print the Rail and the Fork twice.](docs/g90-stand-layout.png)

_The Layout: one Rail, the Cross, the Base and one Fork. Print the Rail and the Fork twice._

`make` renders the Layout (one Rail, the Cross, the Base and one Fork) and the Test Pieces into `build/`. Print the Rail and the Fork twice. Each Part fits a 220 × 220 mm bed, but the whole Layout does not: let the slicer spread it over several plates.

Print the Test Pieces first:

- `joint`: push the two pieces together to check `joint_fit`.
- `fork`: one Rail end and a whole Fork. Hold the Rail end against a real handle end to check `finger_fit`, the pocket between the Lip and the finger, and that the 7 mm `G90` on the finger reads clearly. Slide the Fork's arm past the finger and its bridge into the notch to check `joint_fit`, then slide the Tines along the radio's wide faces: they must pass the handle and stay clear of the rubber feet.
- `face_fit`: the top of the Cross with both fingers. Slide it onto the middle of the radio: it should go on by hand without play. Tune `face_fit` if it is too tight or the radio rocks in it; the Fork's Tines use the same Fit.
- `base_snap`: push the Rail tab into its Base piece until it clicks, then pull it out again; tune `snap_bite` and `snap_hold_angle` if it is too loose or too stiff. Push the Cross tab into the other Base piece to check `joint_fit`, and that the Cross notch clears the Base edge.

## Measurements

The Counterpart Parameters are measured on a real G90 with the plugs in use: an SO-239 elbow (20 mm across, reaching 43 mm below the panel) and a Powerpole DC plug whose lead bends sideways. The grounding knob is only cleared; no ground lead runs through the stand. With a different elbow or DC plug, re-measure `so239_x`, `so239_y`, `elbow_drop`, `elbow_d`, `dc_x`, `dc_y`, `dc_drop`, `dc_d` and `dc_lead_d`. The rear panel height follows from the plugs. If a plug's run can't pass under its handle, or a plug doesn't fit the channel, an assert says so.
