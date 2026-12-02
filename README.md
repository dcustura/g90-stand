# G90 stand

A flat-pack, 3D-printed stand that holds a Xiegu G90 upright for portable operation: the radio stands on the ends of its rear handles, control panel up. The 90° UHF elbow on the SO-239 and the Powerpole DC plug hang into the channel between the Rails and run outward under the handles, so the radio sits as low as those plugs allow (the rear panel is about 44 mm above the table).

Three flat Parts, 5 mm thick, slot together with halving joints, with no tools or fasteners:

- **Rail** (print 2): carries the handle ends and grips the handles from outside.
- **Cross** (print 1): crosses both Rails and grips the wide faces of the body.

To assemble, stand the Cross on edge, then drop both Rails down onto it.

## Building

`make` renders the Layout (one Rail and one Cross) and the Test Pieces for each Variant into `build/`. Print the Rail twice.

Print the Test Pieces first:

- `joint`: push the two pieces together to check `joint_fit`.
- `handle_grip`: try it on a real handle to check `finger_fit` and the support height.

## Variants

- `estimated`: the handle dimensions and connector positions are estimates.
- `measured`: fill in your own measurements of `handle_w`, `handle_overhang`, `handle_h`, `so239_x`, `elbow_drop`, `elbow_d`, `dc_x`, `dc_drop`, `dc_d` and `dc_lead_d`. The rear panel height follows from the plugs. If a plug's run can't pass under its handle, or a plug doesn't fit the channel, an assert says so.
