# G90 stand

![The G90 stand: two Rails and the Cross slotted together on the Base](docs/g90-stand-assembly.png)

A flat-pack, 3D-printed stand that holds a Xiegu G90 upright for portable operation: the radio stands on the ends of its rear handles, control panel up. The 90° UHF elbow on the SO-239 and the Powerpole DC plug hang into the channel between the Rails and run outward under the handles, so the radio sits as low as those plugs allow (the rear panel is about 47 mm above the table). A Base under the channel keeps stones and bumps in an uneven surface away from the plugs.

Three flat Parts slot together with halving joints and tabs, with no tools or fasteners:

- **Rail** (print 2): carries the handle ends and grips the handles from outside.
- **Cross** (print 1): crosses both Rails and grips the wide faces of the body. Its ends step down past the Base and stand on the table as feet.
- **Base** (print 1): a 3 mm strip under the channel; tabs on the Rails and the Cross drop into its slots.

To assemble, lay the Base down and stand the Cross in its centre slot, then drop both Rails onto the Cross and into the Base.

## Building

![The Layout: one Rail, the Cross and the Base. Print the Rail twice.](docs/g90-stand-layout.png)

_The Layout: one Rail, the Cross and the Base. Print the Rail twice._

`make` renders the Layout (one Rail, the Cross and the Base) and the Test Pieces for each Variant into `build/`. Print the Rail twice.

Print the Test Pieces first:

- `joint`: push the two pieces together to check `joint_fit`.
- `handle_grip`: try it on a real handle to check `finger_fit` and the support height.
- `base_slot`: push the Rail and Cross tabs into the Base pieces to check `joint_fit` on the tabs, and that the Cross notch clears the Base edge.

## Laser cutting

The stand can also be laser cut from a single sheet. `make FORMAT=dxf` renders every Layout and Test Piece as DXF Profiles; use the `cut` Variants:

- In `estimated cut` or `measured cut`, set `part_t` and `base_t` to the sheet's **measured** thickness (both assume 3.8 mm birch ply, 0.68 g/cm³), and `bed` to the short side of the laser's work area. The slots follow from `part_t` plus `joint_fit`. Copy your measurements from `measured` into `measured cut` too.
- The DXF is at nominal size: set the kerf offset in the laser software.
- Cut the `joint` and `base_slot` Test Pieces first and tune kerf and `joint_fit` until the joints push together snugly.
- The Layout holds one of each Part: duplicate the Rail in the laser job.

## Variants

- `estimated`: the handle dimensions and connector positions are estimates.
- `measured`: fill in your own measurements of `handle_w`, `handle_overhang`, `handle_h`, `so239_x`, `elbow_drop`, `elbow_d`, `dc_x`, `dc_drop`, `dc_d` and `dc_lead_d`. The rear panel height follows from the plugs. If a plug's run can't pass under its handle, or a plug doesn't fit the channel, an assert says so.
- `estimated cut`, `measured cut`: the same, for laser cutting from one sheet: `base_t = part_t`, no corner reliefs (a laser cuts sharp inside corners), and weight at the sheet's density.
