// Flat-pack stand for a Xiegu G90: holds the radio upright on the ends of its
// rear handles, control panel up, for portable operation.
//
// Four Parts, joined by halving (egg-crate) joints, Snaps and tabs in slots:
//   Rail  (print 2): part_t thick, lies in the XZ plane at y = ±rail_y, under
//                    the long edges of the rear panel. Each handle end sits in
//                    a pocket between the Lip (the web, carried out to the
//                    handle) and the finger, which hold it both ways along x.
//   Cross (print 1): part_t thick, lies in the YZ plane at x = 0, crossing
//                    both Rails.
//   Base  (print 1): base_t thick, lies flat on the table under the channel;
//                    the Rails stand on it and the Cross straddles it.
//                    A Label sunk into its top face shows which side is up.
//   Fork  (print 2): part_t thick, lies flat in the XY plane at each end, its
//                    bottom face flush with the rear panel. Two tapered Tines
//                    run inward along the radio's wide faces and stop it
//                    twisting or tipping across them. They join two arms, one
//                    outside each Rail finger; with a strip inside each
//                    finger they close a slot around it, bracing the Rail
//                    ends together. Past the fingers, an arched bridge joins
//                    them and sits in a horizontal notch in each Rail,
//                    between two jaws. Its outer end, the grip,
//                    sticks out past the jaws. It is held by friction only.
// Every Part carries a Label naming the radio, so it can't be mixed up with
// a stand for another radio: on the Base beside TOP, up one finger of the
// Rail and of the Cross, and on the Fork's grip.
// Assembly order: lay the Base down, stand the Cross in its centre slot, then
// press both Rails down onto the Cross until their tabs click into the Base.
// Seat the radio, then slide a Fork in along x from each end.
//
// Each Rail tab is a Snap: two prongs, freed by slots, with a barb on each
// outer end. The prongs flex in the Rail's plane (the plane it prints in) and
// the barbs catch under a ledge inside the Base slot, whose bottom layers are
// longer than its top. The barbs' retaining faces are angled, so a firm pull
// takes the Base off again. The Cross keeps a plain tab: once the Rails are
// snapped down, it is trapped between them and the Base.
//
// The SO-239 elbow and the Powerpole DC plug hang into the channel between
// the Rails and run outward along it, under the handles; the radio sits as
// low as they allow above the Base (panel_z is derived).
// The Rail webs and the Cross wings stop wing_gap under the panel, clear
// of the grounding knob.
//
// The Base is a strip under the channel, not a plate under the whole
// footprint: it only has to keep bumps in an uneven surface away from the
// plugs. The Cross ends step down past it and stay on the table as outrigger
// feet, which keeps the tipping angles, seats better on uneven ground than a
// wide rigid sheet, and lets the Base share the print bed with the other Parts.
//
// Coordinates: x along the body width, y along the body depth, z up from the
// table. Parts are modelled flat (profile in XY, thickness in Z); the
// Assembly stands them up.

/* [Selection] */
// What to render: the Assembly for review, the Layout for export, one Part, a Test Piece, or the collision check (must render empty).
part = "assembly"; // [assembly, layout, rail, cross, base, fork, test_joint, test_fork, test_face_fit, test_base_snap, collisions]
// Cut the Assembly through the cable channel (keeps y >= 0)
section = false;

/* [Counterpart: G90] */
body_w = 120;
body_d = 45.7;
body_l = 212;
// Thickness of each rear handle (x)
handle_w = 2;
// How far the handles stick out past the rear panel
handle_overhang = 16.5;
// Height of the handles across the body depth (y)
handle_h = 42.5;
// Height of the radio's centre of gravity above the rear panel
cg_above_panel = 110;

/* [Counterpart: connectors] */
// Half-width (y) of the socket row on the rear panel
connector_half_d = 9.85;
// How far the unused sockets stand off the panel (0: they are flush)
socket_depth = 0;
// Grounding knob: x and y of its centre relative to the panel centre (y positive toward the top edge)
ground_x = 42;
ground_y = -10.85;
// Grounding knob diameter
ground_d = 12;
// How far the grounding knob stands off the panel
ground_h = 8;
// x of the SO-239 relative to the panel centre; the elbow points outward, toward this end
so239_x = -40;
// y of the SO-239 relative to the panel centre, positive toward the top edge
so239_y = 0.15;
// from the panel to the axis of the elbow's horizontal leg
elbow_drop = 33;
// outer diameter of the elbow and its leg
elbow_d = 20;
// x of the Powerpole DC plug relative to the panel centre; its leads run outward, toward this end
dc_x = 47;
// y of the Powerpole DC plug relative to the panel centre, positive toward the top edge
dc_y = 7.15;
// from the panel to the lowest point of the Powerpole and its lead bend
dc_drop = 26;
// width of the Powerpole housing
dc_d = 7.4;
// thickness of the DC lead bundle running out under the handle
dc_lead_d = 2.5;

/* [Stand layout] */
// Air between the lowest plug and the top of the Base
floor_gap = 3;
// Minimum gap between a cable run and the handle above it
handle_gap = 1;
// Minimum gap between a plug or cable and the Rails' inner faces
channel_gap = 1;
// Rail centre plane, inset from the long edge of the rear panel
rail_inset = 4.5;
// Least material each Part keeps beside a halving slot: the Rail above its slot, the Cross below its slots
joint_min_web = 12;
// How far the halving joints meet above halfway: shortens the Cross slots, so the Cross bends less there, and lengthens the Rail slot
joint_raise = 3;
// Rail finger height above the support level
finger_h = 45;
// Cross finger height above the support level: taller, so the Cross holds the wide faces over more of their height
cross_finger_h = 75;
// Finger width
finger_w = 12;
// Radius of the rounded Lead-in at the top of each finger
finger_lead_in = 5;
// Height where the gussets finish at each Part's end
gusset_end_h = 10;
// Gusset Bézier control point, outward from the finger's outer face
gusset_ctrl_dx = 8;
// Radius of the rounding at the outer finger tops, the tops of the Part ends and the Rail's web steps
corner_round = 3;
// Radius of the rounding at the bottom of each Part's ends
end_round = 1.5;

/* [Rail] */
rail_half_l = 105;

/* [Cross] */
cross_half_l = 100;
// Width of the locating posts just inside the slots
post_w = 5;
// Gap between the rear panel and the Rail web, Cross wings and posts
wing_gap = 9;

/* [Fork] */
// Width of each Tine at its root (y), where it bends most
fork_tine_w = 12;
// Width of each Tine at its rounded tip
fork_tine_tip_w = 5;
// How far the Tines reach inward from the arms, along the radio's wide faces
fork_tine_l = 20;
// How far the Fork sticks out past the Rail jaws, to be gripped
fork_grip = 8;
// Length of the notch in each Rail that the Fork's bridge sits in, from the finger outward
fork_notch_l = 15;
// Thickness of the Rail jaws above and below the notch
fork_jaw = 6;
// Width (x) of the Fork's bridge in the middle, under the arch between the Rail fingers
fork_bridge_w = 12;
// Width (y) of the strips along the Rail fingers' inner faces, which close the Fork's slots
fork_strip_w = 5;
// Radius of the rounding at the Fork's two outer corners
fork_round = 12;

/* [Base] */
base_t = 3;
// Material outside the Rail slots and their corner reliefs, along the Base's long edges
base_rim = 6;
// Length of each tab on the Rails and the Cross that drops into a Base slot
tab_l = 20;
// Radius of the Corner Reliefs in the inside corners of the Base slots and the halving slots (0 for none)
slot_relief = 1;

/* [Label] */
// Text sunk into the top face of the Base, so it goes down the right way up
label_text = "TOP";
// The radio this stand is for, sunk into every Part
design_label = "G90";
// Letter height on the Base
label_size = 10;
// How deep the letters are sunk
label_depth = 0.6;

/* [Snap] */
// How far each barb overlaps the ledge in the Base slot: the interference the prongs flex past
snap_bite = 0.6;
// Thickness of the ledge at the top of the Base slot that the barbs catch under
snap_ledge = 1.5;
// Angle of the barbs' retaining faces from the horizontal: 0 holds until something breaks, larger pulls apart more easily
snap_hold_angle = 45;
// Width of each prong (along the Rail)
snap_prong_w = 4;
// Height of the slots that free the prongs, from the bottom of the tab
snap_prong_l = 14;
// Width of the slots outside the prongs
snap_slot_w = 1.2;
// Highest bending strain the prongs may reach as the barbs pass the ledge; about 0.03 for PETG
snap_max_strain = 0.03;

/* [Chamfer] */
// Size of the 45° Chamfer along each Part's outline, on both faces
chamfer = 0.6;

/* [Joints and Fit] */
part_t = 5;
// Added to the slot width and the Base slot length; 0.2–0.25 gives squarer joints
joint_fit = 0.20;
// Gap per side between the Rail fingers or Lips and the handles
finger_fit = 0.3;
// Gap per side between the Cross fingers or the Fork's Tines and the radio's wide faces; small, so the radio can't tilt across them
face_fit = 0.2;
// Radius of the rounded Lead-ins at the halving slot mouths; generous, as printed outside corners bulge
slot_lead_in = 2;

/* [Lightening holes] */
// Radii to try, largest first
hole_radii = [14, 11, 9, 7, 5.5];
// Minimum material between a hole and any edge, slot or other hole
hole_margin = 6;
// Pitch of the candidate grid for hole centres
hole_step = 2;
// Fraction of a Part's volume that is plastic after slicing
fill_fraction = 0.6;
// PETG density, g/cm³
density = 1.27;

/* [Print] */
bed = 220;
layout_spacing = 5;

/* [Test Pieces] */
// Length of each piece in the joint Test Piece
test_joint_len = 40;
// Where the Rail end in the Fork Test Piece starts along the Rail (x)
test_grip_from = 50;
// Height of the Rail and Cross pieces in the Base Snap Test Piece, above the top of the Snap slots
test_base_h = 5;

/* [Hidden] */
test_pieces = ["joint", "fork", "face_fit", "base_snap"];
// Each Part's colour, the same in the Assembly and the Layout.
rail_color = "SteelBlue";
cross_color = "Orange";
base_color = "SeaGreen";
fork_color = "MediumPurple";
eps = 0.01;
// Passed to every extrusion so the preview draws the concave, holed Profiles whole.
convexity = 20;
// Chamfers only remove plastic, so the collision check leaves them out.
$chamfered = true;
label_font = "Liberation Sans:style=Bold";
// Space between a finger Label and the sides of its finger
finger_label_inset = 2.5;
// Least material between a Label and any edge or hole
label_clear = 1.5;
$fa = 4;
$fs = 0.4;
bezier_steps = 24;
// Lightening hole search: grid centres per side of a pruning cell. Changes
// only how fast the holes are found, never where they go.
prune_cells = 4;
// From a pruning cell's middle to its farthest centre
prune_reach = hole_step * (prune_cells - 1) / sqrt(2);
assert(prune_reach + eps < min(hole_radii) + hole_margin, "prune_cells too large for the smallest hole");

// The radio sits as low as its plugs allow above the Base.
panel_z = base_t + max(elbow_drop + elbow_d / 2 + floor_gap, dc_drop + floor_gap);
cg_z = panel_z + cg_above_panel;
support_z = panel_z - handle_overhang;
rail_y = body_d / 2 - rail_inset;
slot_w = part_t + joint_fit;
finger_top = support_z + finger_h;
cross_finger_top = support_z + cross_finger_h;
// Top of the Rail web, the Cross wings and the posts, just under the panel
wing_z = panel_z - wing_gap;
// Top of the Cross centre, under the sockets
cross_centre_z = panel_z - socket_depth - wing_gap;
// Height where the halving joints meet, Cross below and Rail above: joint_raise
// above halfway up the height they share, from the Base to the web.
joint_z = (base_t + wing_z) / 2 + joint_raise;
// The face Fit Test Piece reaches hole_margin below the Cross's Rail slots.
test_face_band = wing_z - joint_z + hole_margin;
// Rail fingers grip the outside faces of the handles; the Lip, where the web
// steps down to the handle pocket, grips their inside faces.
rail_finger_in = body_w / 2 + handle_w + finger_fit;
rail_finger_out = rail_finger_in + finger_w;
lip_x = body_w / 2 - finger_fit;
// Cross fingers grip the middle of the body's wide faces, with face_fit.
cross_finger_in = body_d / 2 + face_fit;
cross_finger_out = cross_finger_in + finger_w;
// The Cross slot that takes the Rail at y = +rail_y
cross_slot_in = rail_y - slot_w / 2;
cross_slot_out = rail_y + slot_w / 2;
// The Fork, flat in its final place at the +x end (the other is turned
// 180° about z). Its Tines grip the body's wide faces like the Cross fingers.
fork_z = panel_z;
fork_tine_in = body_d / 2 + face_fit;
fork_half_w = fork_tine_in + fork_tine_w;
// Each arm runs along the outer side of a Rail finger, from flush with the
// finger's inner face; the bridge joins the arms just past the fingers.
fork_in = rail_finger_in;
fork_tine_end = fork_in - fork_tine_l;
fork_slot_end = rail_finger_out + joint_fit / 2;
// The arms' inner edges, beside the Rail fingers' outer faces (y).
fork_arm_in = rail_y + slot_w / 2;
// The notch in each Rail that the bridge sits in, between two jaws (v).
notch_lo = fork_z - joint_fit / 2;
notch_hi = fork_z + part_t + joint_fit / 2;
jaw_x = rail_finger_out + fork_notch_l;
fork_out = jaw_x + fork_grip;
jaw_lo = notch_lo - fork_jaw;
jaw_hi = notch_hi + fork_jaw;
// Printed slot corners fill in, so a square tab can't reach them. Each
// inside corner gets a Corner Relief through it, centred on the diagonal into
// the slot; it cuts relief_bite into each wall.
relief_bite = slot_relief * (1 - 1 / sqrt(2));
relief_in = slot_relief / sqrt(2);
// The Base: a strip under the channel, as long as the Rails.
base_half_w = rail_y + slot_w / 2 + relief_bite + base_rim;
// The notch in the Cross that straddles the Base
cross_notch = base_half_w + joint_fit;
// Rail tabs sit under the pockets, where the handle ends bear down.
rail_tab_x = (lip_x + rail_finger_in) / 2;
// The Base slots take a tab of tab_l, with joint_fit.
base_slot_l = tab_l + joint_fit;
// The Snap, relative to the end of a Rail tab (u outward, v up from the
// table). The barb's retaining face runs through the corner of the ledge,
// which lies joint_fit / 2 past the tab end at the recess top snap_recess_h.
snap_recess_h = base_t - snap_ledge;
snap_tip = [joint_fit / 2 + snap_bite, snap_recess_h - snap_bite * tan(snap_hold_angle)];
snap_face_top = snap_recess_h + joint_fit / 2 * tan(snap_hold_angle);
// The recess under the ledge clears the barb tips by joint_fit / 2.
snap_recess_l = base_slot_l + 2 * (snap_bite + joint_fit / 2);
snap_split = tab_l - 2 * snap_prong_w;
// Bending strain at the prong root as the barb passes the ledge
snap_strain = 1.5 * snap_bite * snap_prong_w / (snap_prong_l - snap_tip.y) ^ 2;
// The Label: in the channel, halfway between the Cross slot and the Rail
// tabs. Its box is an estimate (bold capitals run about 0.92 label_size
// wide), since OpenSCAD cannot measure text without an experimental feature.
label_x = (slot_w / 2 + rail_tab_x - snap_recess_l / 2) / 2;
// Box of a Label's text at letter height s, as [length, height].
function label_box(text, s) = [0.95 * s * len(text), s];
// The Base carries label_text at +label_x and design_label at -label_x.
label_w = max(label_box(label_text, label_size).x, label_box(design_label, label_size).x);
label_h = label_size;
// The finger Labels run upward, centred across the finger, halfway between
// the finger root and its Lead-in: [u, v] of the centre on the flat Part.
finger_label_size = finger_w - 2 * finger_label_inset;
finger_label_box = label_box(design_label, finger_label_size);
rail_label_at = [(rail_finger_in + rail_finger_out) / 2, (support_z + finger_top - finger_lead_in) / 2];
cross_label_at = [(cross_finger_in + cross_finger_out) / 2, (wing_z + cross_finger_top - finger_lead_in) / 2];

// ---- Geometry helpers ----

function bezier(p0, p1, p2, t) = (1 - t) ^ 2 * p0 + 2 * (1 - t) * t * p1 + t ^ 2 * p2;

// Concave gusset from a Part's end (u_end, gusset_end_h) up to the finger's
// top outer corner (finger_out, top), interior points only.
function gusset(finger_out, u_end, top) =
    [for (i = [bezier_steps - 1 : -1 : 1])
        bezier([finger_out, top], [finger_out + gusset_ctrl_dx, support_z],
               [u_end, gusset_end_h], i / bezier_steps)];

// How far from an outside corner a rounding of radius r starts along each
// edge, where a and b are the directions of the two edges away from it.
function round_cut(a, b, r) = r / tan(acos(a * b / (norm(a) * norm(b))) / 2);

// An outside corner p rounded off by an arc of radius r, tangent to both
// edges: from round_cut along a to round_cut along b. Any corner angle; at
// 90° the arc is a quarter circle, as at each Lead-in.
function round_corner(p, a, b, r) =
    let (ua = a / norm(a), ub = b / norm(b), d = round_cut(a, b, r),
         phi = 180 - acos(ua * ub),
         c = p + (ua + ub) / norm(ua + ub) * norm([d, r]),
         v1 = (p + d * ua - c) / r, v2 = (p + d * ub - c) / r,
         n = max(2, ceil(min(phi / $fa, r * PI * phi / 180 / $fs))))
    [for (i = [0 : n]) let (t = i / n) c + r * (sin((1 - t) * phi) * v1 + sin(t * phi) * v2) / sin(phi)];

// A Part's end, from the foot of the end (v_foot) up the end, along the
// gusset to the top outer corner of the finger, with all three corners
// rounded. The gusset meets the rounded corners along its tangents there;
// the gusset points those roundings cut off are dropped.
function rounded_end(finger_out, u_end, v_foot, finger_top) =
    let (foot = [u_end, v_foot], top = [u_end, gusset_end_h], tip = [finger_out, finger_top],
         ctrl = [finger_out + gusset_ctrl_dx, support_z],
         top_cut = round_cut([0, -1], ctrl - top, corner_round),
         tip_cut = round_cut(ctrl - tip, [-1, 0], corner_round))
    concat(round_corner(foot, [-1, 0], [0, 1], end_round),
           round_corner(top, [0, -1], ctrl - top, corner_round),
           [for (q = gusset(finger_out, u_end, finger_top)) if (norm(q - top) > top_cut && norm(q - tip) > tip_cut) q],
           round_corner(tip, ctrl - tip, [-1, 0], corner_round));

// A symmetric outline from its right half, which starts off the centre line
// and ends on it.
function mirrored(half) =
    concat(half, [for (i = [len(half) - 2 : -1 : 0]) [-half[i].x, half[i].y]]);

function vsum(v) = len(v) == 0 ? 0 : v * [for (x = v) 1];

function area(P) = abs(vsum([for (i = [0 : len(P) - 1])
    let (a = P[i], b = P[(i + 1) % len(P)]) a.x * b.y - b.x * a.y])) / 2;

// A closed outline's edges as [a, b, b - a, |b - a|²], worked out once so
// the distance below calls no function per edge.
function edges_of(P) = [for (i = [0 : len(P) - 1])
    let (a = P[i], b = P[(i + 1) % len(P)], d = b - a) [a, b, d, d * d]];

// Distance from p to each edge.
function edge_dists(edges, p) = [for (s = edges)
    let (t = s[3] == 0 ? 0 : max(0, min(1, (p - s[0]) * s[2] / s[3]))) norm(p - (s[0] + t * s[2]))];

// Edges crossed by the ray from p toward +u.
function crossings(edges, p) = len([for (s = edges) let (a = s[0], b = s[1])
    if ((a.y > p.y) != (b.y > p.y) && p.x < (b.x - a.x) * (p.y - a.y) / (b.y - a.y) + a.x) 1]);

// ---- Lightening holes ----
// Greedy and deterministic: for each radius, largest first, scan a fixed grid
// of centres (right half only; each hole is mirrored) and keep every centre
// that leaves hole_margin to the outline, the obstacles and the holes so far.
// Holes are [u, v, r].
//
// For a centre with u > 0, the right half of a mirrored outline is always
// nearer than the left, so the right half closed along the centre line
// (`right_half`) stands in for the whole outline.

function right_half(half) = concat([[0, half[0].y]], half);

// Each grid centre inside the half outline that leaves room for the smallest
// hole, with its free distance d to the outline and the obstacles: [u, v, d].
// Computed once for all radii; no other centre can ever take a hole.
//
// Testing every centre against every edge is what made each render slow, so
// the grid is pruned first, without changing the result. It is split into
// cells of prune_cells x prune_cells centres, and only each cell's middle is
// tested at first. Distance to the outline changes no faster than the point
// moves, so if the middle lies e from the outline, every centre in the cell
// (within prune_reach of it) lies within e ± prune_reach. That rules out
// whole cells that are too near the outline, and spares the inside test
// where a cell is wholly inside. The rest get the full test. If the middle
// lies outside, any centre of the cell that is inside lies within
// prune_reach of the outline, too near for a hole (asserted with
// prune_reach), so the cell is ruled out without measuring e.
//
// The nearest edge to any centre in the cell lies within e + 2 * prune_reach
// of its middle, so each centre is measured against those edges only.
function hole_grid(H, obstacles) =
    let (us = [for (p = H) p.x], vs = [for (p = H) p.y], v0 = min(vs),
         fu = [for (u = [hole_step : hole_step : max(us)]) u],
         fv = [for (v = [v0 + hole_step : hole_step : max(vs)]) v],
         need = min(hole_radii) + hole_margin,
         mid = hole_step * (1 + (prune_cells - 1) / 2),
         edges = edges_of(H),
         cell = hole_step * prune_cells,
         // Per row of cells, the edges that span part of its heights: the
         // only ones the inside test can count for a centre in that row.
         rows = [for (b = [0 : ceil(len(fv) / prune_cells) - 1])
             let (lo = v0 + cell * b + hole_step - eps, hi = lo + cell + 2 * eps)
             [for (s = edges) if (max(s[0].y, s[1].y) >= lo && min(s[0].y, s[1].y) <= hi) s]],
         // Per cell: [state, near edges]. State 0: no centre can take a
         // hole; 1: all inside; 2: test each.
         cells = [for (a = [0 : ceil(len(fu) / prune_cells) - 1])
             [for (b = [0 : len(rows) - 1])
                 let (c = [cell * a + mid, v0 + cell * b + mid])
                 crossings(rows[b], c) % 2 == 0 ? [0]
                 // The row's edges are some of all edges, so their nearest
                 // bounds e from above: often enough to rule the cell out.
                 : min(edge_dists(rows[b], c)) + prune_reach + eps < need ? [0]
                 : let (ds = edge_dists(edges, c), e = min(ds))
                   e + prune_reach + eps < need ? [0]
                   : [e > prune_reach + eps ? 1 : 2,
                      [for (i = [0 : len(edges) - 1]) if (ds[i] <= e + 2 * prune_reach + eps) edges[i]]]]])
    // The centres in the same order as the full grid: u, then v.
    [for (i = [0 : len(fu) - 1])
        let (col = cells[floor(i / prune_cells)])
        for (b = [0 : len(rows) - 1])
            if (col[b][0] > 0)
                for (j = [prune_cells * b : min(len(fv), prune_cells * (b + 1)) - 1])
                    let (p = [fu[i], fv[j]])
                    if (col[b][0] == 1 || crossings(rows[b], p) % 2 == 1)
                        let (d = min(concat(edge_dists(col[b][1], p),
                                            [for (o = obstacles) norm(p - [o.x, o.y]) - o[2]])))
                        if (d >= need) [p.x, p.y, d]];

// Holes stay at least min_u from the centre line, measured to their edges.
function hole_candidates(grid, r, min_u) =
    [for (g = grid) if (g.x >= r + hole_margin / 2 && g.x - r >= min_u && g[2] >= r + hole_margin) [g.x, g.y]];

function hole_clear(p, r, holes) =
    len([for (h = holes) if (norm(p - [h.x, h.y]) < r + h[2] + hole_margin) 1]) == 0;

function pick_holes(c, r, i = 0, holes = []) =
    i >= len(c) ? holes
    : pick_holes(c, r, i + 1, hole_clear(c[i], r, holes) ? concat(holes, [[c[i].x, c[i].y, r]]) : holes);

function place_holes(grid, min_u = 0, i = 0, holes = []) =
    i >= len(hole_radii) ? holes
    : place_holes(grid, min_u, i + 1, pick_holes(hole_candidates(grid, hole_radii[i], min_u), hole_radii[i], 0, holes));

function with_mirrors(holes) = concat(holes, [for (h = holes) [-h.x, h.y, h[2]]]);

// ---- Outlines (u along the Part, v = height above the table) ----

// The Rail stands on the Base, with a Snap tab down into it under each
// pocket: two barbed prongs, a slot outside each and one between them.
function snap_tab(u_in, u_out) =
    let (ti = u_in + snap_prong_w, to = u_out - snap_prong_w)
    [[u_in - snap_slot_w, base_t], [u_in - snap_slot_w, snap_prong_l], [u_in, snap_prong_l],
     [u_in, snap_face_top], [u_in - snap_tip.x, snap_tip.y], [u_in, 0], [ti, 0],
     [ti, snap_prong_l], [to, snap_prong_l], [to, 0],
     [u_out, 0], [u_out + snap_tip.x, snap_tip.y], [u_out, snap_face_top],
     [u_out, snap_prong_l], [u_out + snap_slot_w, snap_prong_l], [u_out + snap_slot_w, base_t]];

// u where an outline P, rising in v, crosses height v.
function u_at(P, v) =
    let (i = [for (i = [0 : len(P) - 2]) if (P[i].y <= v && P[i + 1].y > v) i][0], a = P[i], b = P[i + 1])
    a.x + (b.x - a.x) * (v - a.y) / (b.y - a.y);

// The Rail end, with the two jaws around the Fork notch standing out of the
// gusset: out along the lower jaw, in along the notch to the finger, and out
// and back along the upper jaw.
function with_jaws(end) = concat(
    [for (p = end) if (p.y < jaw_lo) p], [[u_at(end, jaw_lo), jaw_lo]],
    round_corner([jaw_x, jaw_lo], [-1, 0], [0, 1], corner_round),
    round_corner([jaw_x, notch_lo], [0, -1], [-1, 0], slot_lead_in),
    [[rail_finger_out, notch_lo], [rail_finger_out, notch_hi]],
    round_corner([jaw_x, notch_hi], [-1, 0], [0, 1], slot_lead_in),
    round_corner([jaw_x, jaw_hi], [0, -1], [-1, 0], corner_round),
    [[u_at(end, jaw_hi), jaw_hi]], [for (p = end) if (p.y > jaw_hi) p]);
rail_end = rounded_end(rail_finger_out, rail_half_l, base_t, finger_top);

rail_half = concat(
    [[slot_w / 2, joint_z]], round_corner([slot_w / 2, base_t], [0, 1], [1, 0], slot_lead_in),
    snap_tab(rail_tab_x - tab_l / 2, rail_tab_x + tab_l / 2),
    with_jaws(rail_end),
    round_corner([rail_finger_in, finger_top], [1, 0], [0, -1], finger_lead_in),
    [[rail_finger_in, support_z], [lip_x, support_z]],
    round_corner([lip_x, wing_z], [0, -1], [-1, 0], corner_round),
    [[0, wing_z]]);
rail_outline = mirrored(rail_half);

// The Corner Reliefs at the closed end of the halving slot, which takes the
// Cross from below, and of the Fork notch. The handle pockets have none: the
// handle ends stand on the whole pocket floor.
rail_reliefs = slot_relief > 0 ? with_mirrors([
    [slot_w / 2 - relief_in, joint_z - relief_in, slot_relief],
    [rail_finger_out + relief_in, notch_lo + relief_in, slot_relief],
    [rail_finger_out + relief_in, notch_hi - relief_in, slot_relief]]) : [];

// The Cross straddles the Base, with one tab down into it at the centre; its
// ends stand on the table.
cross_half = concat(
    [[tab_l / 2, 0], [tab_l / 2, base_t], [cross_notch, base_t], [cross_notch, 0]],
    rounded_end(cross_finger_out, cross_half_l, 0, cross_finger_top),
    round_corner([cross_finger_in, cross_finger_top], [1, 0], [0, -1], finger_lead_in),
    [[cross_finger_in, wing_z]],
    round_corner([cross_slot_out, wing_z], [1, 0], [0, -1], slot_lead_in),
    [[cross_slot_out, joint_z], [cross_slot_in, joint_z]],
    round_corner([cross_slot_in, wing_z], [0, -1], [-1, 0], slot_lead_in),
    [[cross_slot_in - post_w, wing_z],
     [cross_slot_in - post_w, cross_centre_z], [0, cross_centre_z]]);
cross_outline = mirrored(cross_half);

// The Fork, in the XY plane, holds material only where it is strained.
// Pushed sideways by the radio, each Tine bends most at its root, so it
// narrows from fork_tine_w there as the square root of the distance from its
// tip, for about even strain all along, down to fork_tine_tip_w near its
// rounded tip.
// The Tines join two arms, one outside each Rail finger. A strip along each
// finger's inner face closes a slot around the finger with its arm, so the
// Fork holds both Rail ends both ways across the stand and braces them
// together. The bridge ties the arms and strips together past the fingers;
// between the strips, where nothing bears on it, its inner edge is a
// half-ellipse arch, fork_bridge_w short of its outer end, carrying on from
// the strips' inner faces.
fork_tip_x = fork_tine_end + fork_tine_tip_w / 2;
// The strips' outer faces, beside the Rail fingers' inner faces (y).
fork_strip_out = rail_y - slot_w / 2;
fork_arch = [fork_out - fork_bridge_w - fork_slot_end, fork_strip_out - fork_strip_w];
function fork_tine_y(x) = fork_tine_in
    + max(fork_tine_tip_w, fork_tine_w * sqrt(max(0, x - fork_tine_end) / (fork_in - fork_tine_end)));
// The half at y >= 0, counter-clockwise from the outer end's middle to the
// arch's crown.
fork_half = concat(
    [[fork_out, 0]],
    round_corner([fork_out, fork_half_w], [0, -1], [-1, 0], fork_round),
    [for (i = [0 : bezier_steps]) let (x = fork_in - (fork_in - fork_tip_x) * i / bezier_steps) [x, fork_tine_y(x)]],
    [for (a = [90 + 180 / bezier_steps : 180 / bezier_steps : 270 - 180 / bezier_steps])
        [fork_tip_x, fork_tine_in + fork_tine_tip_w / 2] + fork_tine_tip_w / 2 * [cos(a), sin(a)]],
    [[fork_tip_x, fork_tine_in], [fork_in, fork_tine_in]],
    round_corner([fork_in, fork_arm_in], [0, 1], [1, 0], min(slot_lead_in, fork_tine_in - fork_arm_in)),
    // the slot's closed end, then back along the strip
    [[fork_slot_end, fork_arm_in], [fork_slot_end, fork_strip_out]],
    round_corner([fork_in, fork_strip_out], [1, 0], [0, -1], slot_lead_in),
    round_corner([fork_in, fork_arch.y], [0, 1], [1, 0], slot_lead_in),
    [for (a = [90 : -90 / bezier_steps : 0]) [fork_slot_end + fork_arch.x * cos(a), fork_arch.y * sin(a)]]);
fork_outline = concat(fork_half, [for (i = [len(fork_half) - 2 : -1 : 1]) [fork_half[i].x, -fork_half[i].y]]);
module fork_profile() polygon(fork_outline);
// Corner Reliefs at both inside corners of each slot's closed end, at the
// fingers' corners.
fork_reliefs = slot_relief > 0 ? [for (s = [-1, 1], y = [fork_arm_in - relief_in, fork_strip_out + relief_in])
    [fork_slot_end - relief_in, s * y, slot_relief]] : [];
// The Fork's Label runs across the middle of the bridge, as large as on the
// fingers.
fork_label_at = [fork_out - fork_bridge_w / 2, 0];

// Corner Reliefs at the closed ends of the halving slots, which take the
// Rails from above.
cross_reliefs = slot_relief > 0 ? with_mirrors([
    [cross_slot_in + relief_in, joint_z + relief_in, slot_relief],
    [cross_slot_out - relief_in, joint_z + relief_in, slot_relief]]) : [];

rail_holes = with_mirrors(place_holes(hole_grid(right_half(rail_half), rail_reliefs)));
// The Cross keeps no hole inside its fingers' outer faces: each wing (finger
// and gusset) joins the centre only through the neck below the Rail slot,
// and a hole there lets the wing swing outward as the radio tilts.
cross_holes = with_mirrors(place_holes(hole_grid(right_half(cross_half), cross_reliefs), cross_finger_out));

// The Base, flat in its final place: [x, y, length along x, width along y]
// for each slot. One per Rail tab, and the Cross tab at the centre.
base_slots = concat(
    [for (sx = [-1, 1], sy = [-1, 1]) [sx * rail_tab_x, sy * rail_y, base_slot_l, slot_w]],
    [[0, 0, slot_w, base_slot_l]]);
// A relief at each corner of each slot.
base_reliefs = slot_relief > 0 ? [for (s = base_slots, cx = [-1, 1], cy = [-1, 1])
    [s.x + cx * (s[2] / 2 - relief_in), s.y + cy * (s[3] / 2 - relief_in), slot_relief]] : [];

// ---- Design rules ----

assert(joint_fit >= 0 && finger_fit >= 0 && face_fit >= 0, "joint_fit, finger_fit and face_fit must not be negative");
assert(joint_min_web >= part_t, "joint_min_web must be at least part_t");
assert(joint_z - base_t >= joint_min_web && joint_z - base_t > slot_lead_in,
       "Less than joint_min_web of Cross below the halving joint, above the Base: the panel is too low");
assert(wing_z - joint_z >= joint_min_web, "Less than joint_min_web of Rail above the halving joint: the panel is too low");
assert(cross_centre_z > joint_z, "Cross centre must rise above joint_z");
assert(cross_finger_in > cross_slot_out + slot_lead_in, "Cross finger runs into the Rail slot");
assert(slot_lead_in > 0 && finger_lead_in > 0 && finger_lead_in < min(finger_w, finger_h, cross_finger_h),
       "Lead-ins must be positive, and the finger Lead-in smaller than the finger");
assert(corner_round > 0 && end_round > 0, "corner_round and end_round must be positive");
assert(corner_round <= wing_z - support_z, "corner_round is taller than the Rail's web step");
for (e = [[rail_finger_out, rail_half_l, base_t, finger_top], [cross_finger_out, cross_half_l, 0, cross_finger_top]])
    let (ctrl = [e[0] + gusset_ctrl_dx, support_z])
    assert(end_round + round_cut([0, -1], ctrl - [e[1], gusset_end_h], corner_round) <= gusset_end_h - e[2]
           && finger_lead_in + round_cut(ctrl - [e[0], e[3]], [-1, 0], corner_round) <= finger_w,
           "The roundings at a Part's end or finger top overlap: lower corner_round or end_round");
assert(cross_slot_in - post_w > 0, "Locating posts cross the centre line");
assert(rail_finger_out + gusset_ctrl_dx < rail_half_l && cross_finger_out + gusset_ctrl_dx < cross_half_l,
       "Gusset control point lies past the Part's end");
assert(gusset_end_h < support_z, "gusset_end_h must be below the support level");
assert(wing_gap >= 0, "wing_gap must not be negative");

// The Base and its tabs.
assert(base_t > 0 && tab_l > 0, "base_t and tab_l must be positive");
assert(gusset_end_h > base_t, "The gussets end below the top of the Base");
assert(base_rim >= hole_margin, "base_rim leaves less than hole_margin outside the Rail slots");
assert(slot_relief >= 0 && 2 * slot_relief <= slot_w, "slot_relief must be between 0 and half the slot width");
assert(rail_tab_x - tab_l / 2 - snap_slot_w >= slot_w / 2 + slot_lead_in + hole_margin,
       "Rail tab runs into the Rail's halving slot");
assert(rail_tab_x + snap_recess_l / 2 + hole_margin <= rail_half_l,
       "Rail tab slot leaves less than hole_margin to the end of the Base");

// The Snaps.
assert(snap_bite > 0 && snap_slot_w > 0 && snap_hold_angle >= 0 && snap_hold_angle < 90,
       "snap_bite and snap_slot_w must be positive, snap_hold_angle in [0, 90)");
assert(snap_ledge > 0 && snap_recess_h > 0, "snap_ledge must leave room for a recess under it within base_t");
assert(snap_face_top < base_t, "The barbs' retaining faces reach the top of the Base: snap_ledge too thin");
// A lead-in steeper than 45° from the push direction jams instead of flexing the prongs.
assert(snap_tip.y >= snap_tip.x,
       "The barb's lead-in is steeper than 45°: thicken the Base, or lower snap_bite or snap_hold_angle");
assert(snap_split >= 2 * snap_bite + snap_slot_w, "The prongs are too wide to close past the ledge");
assert(snap_strain <= snap_max_strain,
       str("The prongs strain ", snap_strain, " passing the ledge: lengthen snap_prong_l or narrow snap_prong_w"));
assert(snap_prong_l > base_t && snap_prong_l + hole_margin <= support_z,
       "snap_prong_l must clear the Base and leave hole_margin below the pocket floor");
// The Label.
assert(chamfer >= 0 && 3 * chamfer <= min(part_t, base_t), "chamfer must be between 0 and a third of the thinnest Part");
assert(label_depth > 0 && label_depth <= base_t / 2, "label_depth must be positive and at most half of base_t");
assert(label_x - label_w / 2 >= slot_w / 2 + slot_relief + label_clear, "A Base Label runs into the Cross slot: shorten its text or lower label_size");
assert(label_h / 2 + label_clear <= rail_y - part_t / 2, "A Base Label reaches under a Rail: lower label_size");
assert(label_x + label_w / 2 + label_clear <= rail_half_l, "A Base Label runs off the end of the Base");
// The finger Labels: [name, centre, lowest v of the finger's inner face, holes, finger top].
function rect_dist(c, half, p) = norm([max(abs(p.x - c.x) - half.x, 0), max(abs(p.y - c.y) - half.y, 0)]);
function finger_label_check(f) =
    let (c = f[1], half = [finger_label_box.y, finger_label_box.x] / 2)
    assert(finger_label_inset >= label_clear, "finger_label_inset leaves less than label_clear beside a finger Label")
    assert(c.y + half.y + label_clear <= f[4] - finger_lead_in,
           str("The ", f[0], " finger Label runs into the finger's Lead-in: shorten design_label"))
    assert(c.y - half.y - label_clear >= f[2],
           str("The ", f[0], " finger Label runs below the finger: shorten design_label"))
    assert(len([for (h = f[3]) if (rect_dist(c, half, h) - h[2] < label_clear) 1]) == 0,
           str("The ", f[0], " finger Label runs into a hole or Corner Relief"))
    true;
finger_label_checks = [for (f = [["Rail", rail_label_at, support_z, concat(rail_reliefs, rail_holes), finger_top],
                                 ["Cross", cross_label_at, wing_z, concat(cross_reliefs, cross_holes), cross_finger_top]])
    finger_label_check(f)];

assert(tab_l / 2 <= rail_y - part_t / 2, "Cross tab reaches past the Rails' inner faces");
assert(cross_notch + hole_margin <= cross_half_l, "The Cross is too short to step past the Base");

// The handle ends rest in the pockets between the Lips and the fingers.
assert(support_z < wing_z, "The pockets must be lower than the web: handle_overhang too small");
assert(rail_y + part_t / 2 <= handle_h / 2, "Rails lie outside the handle ends");

// Body: |x| < body_w/2, |y| < body_d/2, z > panel_z. Both Parts stay at or
// below wing_z under it, and the Cross fingers stand outside it.
assert(cross_finger_in > body_d / 2, "Cross fingers enter the body");
// Handles: body_w/2 < |x| < body_w/2 + handle_w, |y| < handle_h/2, z > support_z.
assert(rail_finger_in > body_w / 2 + handle_w, "Rail fingers enter the handles");
// Connector Keep-out Zone: |x| < body_w/2, |y| < connector_half_d, z > panel_z - socket_depth.
assert(rail_y - part_t / 2 >= connector_half_d, "Rails enter the connector Keep-out Zone");
assert(cross_slot_in - post_w >= connector_half_d, "Locating posts enter the connector Keep-out Zone");

// Plug Keep-out Zones: each plug hangs from the panel at x, then its run
// (elbow leg and coax, or DC leads) heads outward along the channel, under
// that end's handle and out past the Part ends.
// [name, x, y, hanging width, drop to lowest point, run width, drop to run top]
plugs = [
    ["Elbow", so239_x, so239_y, elbow_d, elbow_drop + elbow_d / 2, elbow_d, elbow_drop - elbow_d / 2],
    ["DC", dc_x, dc_y, dc_d, dc_drop, dc_lead_d, dc_drop - dc_lead_d]];
function plug_check(p) =
    assert(abs(p[1]) - p[3] / 2 >= part_t / 2 + channel_gap,
           str(p[0], " plug hits the Cross: move it further from x = 0"))
    assert(abs(p[2]) + max(p[3], p[5]) / 2 + channel_gap <= rail_y - part_t / 2,
           str(p[0], " plug or run does not fit the channel between the Rails"))
    assert(p[6] >= handle_overhang + handle_gap,
           str(p[0], " run passes ", p[6] - handle_overhang,
               " mm under the handle, less than handle_gap: the radio's handles block this route,",
               " and no stand dimension can change that"))
    true;
plug_checks = [for (p = plugs) plug_check(p)];

// Grounding knob Keep-out Zone: a cylinder ground_h deep under the panel.
// The Rail webs and the Cross wings stop wing_gap below the panel.
assert(abs(ground_x) - ground_d / 2 >= part_t / 2, "The grounding knob hits the Cross");
assert(wing_gap > ground_h || abs(ground_y) + ground_d / 2 <= rail_y - part_t / 2,
       "The grounding knob hangs into a Rail web: raise wing_gap past ground_h");

// The Fork and the notch it sits in.
assert(fork_notch_l > 0 && fork_grip >= 0, "fork_notch_l must be positive, fork_grip not negative");
assert(fork_tine_tip_w > 0 && fork_tine_tip_w < fork_tine_w, "fork_tine_tip_w must be positive and less than fork_tine_w");
assert(fork_tine_end >= part_t / 2 + face_fit, "The Tines reach the Cross fingers: shorten fork_tine_l");
assert(fork_tip_x < fork_in, "The Tines are too short: lengthen fork_tine_l");
assert(fork_arch.x > 0 && fork_arch.y > 0, "The bridge leaves no arch between the strips: lower fork_bridge_w or fork_strip_w");
assert(fork_round > 0 && fork_round <= fork_half_w - fork_arm_in && fork_round <= fork_out - fork_in,
       "fork_round must be positive, and stay outside the Rails and short of the arms' inner ends");
assert(fork_jaw >= hole_margin && fork_jaw >= corner_round + slot_lead_in,
       "fork_jaw leaves the Rail too thin around the notch: at least hole_margin and corner_round + slot_lead_in");
assert(jaw_lo - corner_round >= gusset_end_h + corner_round && jaw_hi + corner_round <= finger_top - corner_round,
       "The jaws run into the rounded corners at the Rail's end or finger top");
assert(jaw_x - corner_round >= u_at(rail_end, jaw_lo), "The lower jaw does not stand out of the gusset: lengthen fork_notch_l");
assert(fork_slot_end + slot_relief + hole_margin <= jaw_x,
       "Too little bridge between the Fork's slots and the notch mouth: lengthen fork_notch_l");
// The Label spans the middle, where the arch's crown comes nearest.
assert(fork_bridge_w >= finger_label_size + 2 * label_clear
       && label_box(design_label, finger_label_size).x / 2 + label_clear <= fork_half_w,
       "The Fork's Label does not fit the bridge: widen fork_bridge_w");
assert(fork_strip_w >= 2 * slot_lead_in, "fork_strip_w is too narrow for the rounding at its inner end");
// Body and handles: the Tines stand outside the body's wide faces; the block
// starts outside the handles.
assert(fork_tine_in > body_d / 2 && fork_tine_in > handle_h / 2, "The Tines enter the body or the handles");

// The face Fit Test Piece keeps hole_margin of band below the Rail slots.

// Print bed.
// Where each Part sits across the Layout (y): Rail, then Cross, then Base,
// then Fork.
layout_cross_y = finger_top + layout_spacing;
layout_base_y = layout_cross_y + cross_finger_top + layout_spacing + base_half_w;
layout_fork_y = layout_base_y + base_half_w + layout_spacing + fork_half_w;
layout_size = [2 * max(rail_half_l, cross_half_l), layout_fork_y + fork_half_w];
// Each Part fits the bed; the Layout may not, and the slicer spreads it over Plates.
assert(2 * rail_half_l <= bed && 2 * cross_half_l <= bed && max(finger_top, cross_finger_top) <= bed
       && fork_out - fork_tine_end <= bed && 2 * fork_half_w <= bed, "A Part does not fit the bed");

// ---- Report ----

function part_area(P, holes) = area(P) - vsum([for (h = holes) PI * h[2] ^ 2]);
base_area = 2 * rail_half_l * 2 * base_half_w - vsum([for (s = base_slots) s[2] * s[3]]);
fork_area = area(fork_outline);
solid_g = ((2 * part_area(rail_outline, rail_holes) + part_area(cross_outline, cross_holes) + 2 * fork_area) * part_t
           + base_area * base_t) / 1000 * density;

// Distance from the centre to the nearest edge of the support polygon: the
// hull of the Base corners and the Cross ends, which touch the table short of
// their rounded bottom corners.
function line_dist(a, b) = abs(a.x * (b.y - a.y) - a.y * (b.x - a.x)) / norm(b - a);
foot_rail = [rail_half_l, base_half_w];
foot_cross = [part_t / 2, cross_half_l - end_round];
tip = [atan(rail_half_l / cg_z), atan(foot_cross.y / cg_z),
       atan(line_dist(foot_rail, foot_cross) / cg_z)];

module report() {
    echo(str("Rear panel height: ", panel_z, " mm; support level ", support_z, " mm"));
    echo(str("Footprint: ", 2 * max(rail_half_l, fork_out), " x ", 2 * cross_half_l, " mm"));
    echo(str("Layout: ", layout_size.x, " x ", layout_size.y, " mm"));
    echo(str("Lightening holes: Rail ", len(rail_holes), ", Cross ", len(cross_holes)));
    echo(str("Weight (2 Rails + Cross + Base + 2 Forks, PETG): ", round(solid_g * fill_fraction), " g at fill ",
             fill_fraction, ", ", round(solid_g), " g solid"));
    echo(str("Snap: prong strain ", snap_strain, " passing the ledge (limit ", snap_max_strain, ")"));
    echo(str("Tipping angle: ", round(tip[0]), "° over a Rail end, ", round(tip[1]),
             "° over a Cross end, ", round(tip[2]), "° diagonally (the limit)"));
}

// ---- Parts (modelled flat) ----

// The first child, t thick, less the other children and round holes [u, v, r].
// The first child, t thick, less the other children and round holes [u, v, r],
// with a Chamfer along each edge of the outline P on both faces, except in
// the sharp zones (see chamfer_cutters).
module part_from(t, holes, P, sharp = [], fold = "x")
    difference() {
        linear_extrude(t, convexity = convexity)
            difference() {
                children(0);
                if ($children > 1) children([1 : $children - 1]);
                for (h = holes) translate([h.x, h.y]) circle(h[2]);
            }
        if ($chamfered && chamfer > 0) chamfer_cutters(P, t, sharp, fold);
    }

// Twice the signed area of an outline: positive when it runs counter-clockwise.
function winding(P) = vsum([for (i = [0 : len(P) - 1]) let (a = P[i], b = P[(i + 1) % len(P)]) a.x * b.y - b.x * a.y]);

// The Chamfer, cut off a Part along its outline P: for each edge and face,
// a wedge with an exact 45° side, the hull of the edge on the side wall,
// chamfer below the face, and the edge chamfer in across the face. Each
// wedge ends at its corners in the plane halfway between its edge and the
// next (the mitre), so neighbouring wedges meet exactly there, at outside and
// inside corners alike, as a chamfer from CAD would. The wedges overreach by
// eps outside the Part, so the cut leaves no skin.
// Tabs and slots stay sharp, so they bear and grip over the full thickness:
// an edge whose middle lies in one of the sharp zones [u0, u1, v0, v1] gets
// no wedge. The outlines are symmetric, so the zones are given for one side:
// fold "x" measures u as |x|, fold "y" measures v as |y|.
function in_zone(m, zones, fold) =
    let (q = fold == "x" ? [abs(m.x), m.y] : [m.x, abs(m.y)])
    len([for (z = zones) if (q.x >= z[0] && q.x <= z[1] && q.y >= z[2] && q.y <= z[3]) 1]) > 0;
function outward_normals(P, w) = [for (i = [0 : len(P) - 1])
    let (d = P[(i + 1) % len(P)] - P[i]) w * [d.y, -d.x] / norm(d)];
// Where the inset of the two edges at vertex i meet, per unit of inset; held
// to 5 units at the sharpest corners.
function mitre(N, i) = let (a = N[(i + len(N) - 1) % len(N)], b = N[i]) (a + b) / max(1 + a * b, 0.08);
module chamfer_cutters(P0, t, sharp, fold)
    let (P = [for (i = [0 : len(P0) - 1]) if (norm(P0[(i + 1) % len(P0)] - P0[i]) > eps / 10) P0[i]],
         n = len(P), N = outward_normals(P, winding(P) > 0 ? 1 : -1),
         M = [for (i = [0 : n - 1]) mitre(N, i)], c = chamfer, e = eps)
    for (i = [0 : n - 1], f = [[t - c - e, t + e], [c + e, -e]])  // [wall end, face side] for each face
        let (j = (i + 1) % n)
        if (!in_zone((P[i] + P[j]) / 2, sharp, fold))
        hull() polyhedron(points = [for (k = [i, j]) each [
            concat(P[k] + e * M[k], f[0]),
            concat(P[k] + e * M[k], f[1]),
            concat(P[k] - (c + e) * M[k], f[1])]],
            faces = [[0, 1, 2, 3, 4, 5]]);

// A Label of text at letter height s, centred at [u, v] and turned by angle,
// sunk into the top face of a Part t thick.
module label(text, s, at, t, angle = 0)
    translate([at.x, at.y, t - label_depth]) rotate(angle)
        linear_extrude(label_depth + eps, convexity = convexity)
            text(text, size = s, font = label_font, halign = "center", valign = "center");

module rail()
    difference() {
        part_from(part_t, concat(rail_reliefs, rail_holes), rail_outline, rail_sharp) polygon(rail_outline);
        label(design_label, finger_label_size, rail_label_at, part_t, 90);
    }
module cross()
    difference() {
        part_from(part_t, concat(cross_reliefs, cross_holes), cross_outline, cross_sharp) polygon(cross_outline);
        label(design_label, finger_label_size, cross_label_at, part_t, 90);
    }
// Modelled in its final place, less the height: the bottom face at z = 0.
module fork()
    difference() {
        part_from(part_t, fork_reliefs, fork_outline, fork_sharp, "y") fork_profile();
        label(design_label, finger_label_size, fork_label_at, part_t, 90);
    }

// The Rail slots (the first four) are longer under the ledge, for the barbs.
// The Labels are sunk into the top face.
// The sharp zones, where tabs and slots keep square edges (see
// chamfer_cutters). The halving slots keep only their straight walls and
// closed ends sharp; the Lead-ins at their mouths are chamfered, so no edge
// there is sharp. Elsewhere each Lead-in at a mouth stays sharp too. The
// Rail: its halving slot, its Snap tabs with the slots beside them, the
// handle pocket from the Lip's rounded top to the finger's inner face, and
// the Fork notch.
rail_sharp = [
    [0, slot_w / 2 + eps, base_t + slot_lead_in - eps, joint_z + eps],
    [rail_tab_x - tab_l / 2 - snap_slot_w - eps, rail_tab_x + tab_l / 2 + snap_slot_w + eps, -eps, snap_prong_l + eps],
    [lip_x - corner_round - eps, rail_finger_in + eps, support_z - eps, finger_top - finger_lead_in],
    [rail_finger_out - eps, jaw_x + eps, notch_lo - slot_lead_in - eps, notch_hi + slot_lead_in + eps]];
// The Cross: its halving slots, and its tab with the notch over the Base.
cross_sharp = [
    [cross_slot_in - eps, cross_slot_out + eps, joint_z - eps, wing_z - slot_lead_in + eps],
    [0, cross_notch + eps, -eps, base_t + eps]];
// The Fork: the walls and closed end of each slot around a Rail finger; the
// Lead-ins at the slot mouths are chamfered, as on the halving slots.
fork_sharp = [[fork_in + slot_lead_in - eps, fork_slot_end + eps, fork_strip_out - eps, fork_arm_in + eps]];

base_outline = [[-rail_half_l, -base_half_w], [rail_half_l, -base_half_w], [rail_half_l, base_half_w], [-rail_half_l, base_half_w]];
module base()
    difference() {
        part_from(base_t, base_reliefs, base_outline) {
            square([2 * rail_half_l, 2 * base_half_w], center = true);
            for (s = base_slots) translate([s.x, s.y]) square([s[2], s[3]], center = true);
        }
        for (s = [for (i = [0 : 3]) base_slots[i]])
            translate([s.x, s.y, snap_recess_h / 2 - eps])
                cube([snap_recess_l, s[3], snap_recess_h + 2 * eps], center = true);
        label(label_text, label_size, [label_x, 0], base_t);
        label(design_label, label_size, [-label_x, 0], base_t);
    }

// ---- Placement in the Assembly ----

module place_rail(y) translate([0, y + part_t / 2, 0]) rotate([90, 0, 0]) children();
module place_cross() translate([-part_t / 2, 0, 0]) rotate([90, 0, 90]) children();
// side 1 puts a Fork at the +x end, -1 at the -x end.
module place_fork(side) rotate([0, 0, side > 0 ? 0 : 180]) translate([0, 0, fork_z]) children();

// Each Part in its Assembly place: 0, 1 the Rails, 2 the Cross, 3 the Base,
// 4, 5 the Forks.
stand_parts = 6;
module stand_part(i)
    if (i < 2) color(rail_color) place_rail(i == 0 ? rail_y : -rail_y) rail();
    else if (i == 2) color(cross_color) place_cross() cross();
    else if (i == 3) color(base_color) base();
    else color(fork_color) place_fork(i == 4 ? 1 : -1) fork();

module stand() for (i = [0 : stand_parts - 1]) stand_part(i);

// ---- Counterparts and Keep-out Zones (stand-ins) ----

handle_stand_in_l = 80;
zone_reach = max(rail_half_l, cross_half_l) + 20;

module body() translate([-body_w / 2, -body_d / 2, panel_z]) cube([body_w, body_d, body_l]);

module handles()
    for (s = [-1, 1])
        translate([s > 0 ? body_w / 2 : -body_w / 2 - handle_w, -handle_h / 2, support_z])
            cube([handle_w, handle_h, handle_stand_in_l]);

module connector_zone()
    if (socket_depth > 0) translate([-body_w / 2, -connector_half_d, panel_z - socket_depth])
        cube([body_w, 2 * connector_half_d, socket_depth]);

// A plug hanging from the panel, then its run outward along x past the Part ends.
module plug_zone(p) {
    x = p[1];
    y = p[2];
    translate([x - p[3] / 2, y - p[3] / 2, panel_z - p[4]]) cube([p[3], p[3], p[4]]);
    translate([x < 0 ? -zone_reach : x, y - p[5] / 2, panel_z - p[4]])
        cube([zone_reach - abs(x), p[5], p[4] - p[6]]);
}

module ground_zone()
    translate([ground_x, ground_y, panel_z - ground_h]) cylinder(d = ground_d, h = ground_h);

module keep_out_zones() {
    connector_zone();
    ground_zone();
    for (p = plugs) plug_zone(p);
}

// ---- Views ----

module assembly() {
    report();
    section_cut() stand();
    %section_cut() { body(); handles(); }
    %section_cut() color("Red", 0.3) keep_out_zones();
}

module section_cut()
    if (section)
        intersection() {
            children();
            translate([-2 * zone_reach, 0, -1]) cube([4 * zone_reach, 2 * zone_reach, panel_z + body_l + 2]);
        }
    else
        children();

// The Counterparts and Keep-out Zones. The handles are lifted by eps: their
// ends rest in the pockets by design.
module obstacles() { body(); translate([0, 0, eps]) handles(); keep_out_zones(); }

// The path each Fork sweeps as it slides out along x, past the stand's end.
fork_path_l = 2 * fork_out;
module fork_paths()
    for (side = [1, -1]) place_fork(side)
        linear_extrude(part_t, convexity = convexity)
            minkowski() { fork_profile(); square([fork_path_l, eps]); }

// A Part as the collision check sees it: the Base loses eps off its top
// face, where the Rails and the Cross rest by design. (Lowering it instead
// would push the Snap ledges into the barbs, which touch them by design.)
module check_part(i)
    if (i == 3) intersection() { stand_part(i); translate([-500, -500, -1]) cube([1000, 1000, base_t - eps + 1]); }
    else stand_part(i);

// Everything that overlaps; must be empty: a Part and a Counterpart or
// Keep-out Zone, two Parts, or a Fork's path out and anything but the Forks.
module collisions() {
    $chamfered = false;
    intersection() { stand(); obstacles(); }
    for (i = [0 : stand_parts - 2], j = [i + 1 : stand_parts - 1])
        intersection() { check_part(i); check_part(j); }
    intersection() {
        fork_paths();
        union() { for (i = [0 : 3]) check_part(i); obstacles(); }
    }
}

module layout() {
    color(rail_color) rail();
    color(cross_color) translate([0, layout_cross_y, 0]) cross();
    color(base_color) translate([0, layout_base_y, 0]) base();
    color(fork_color) translate([-(fork_tine_end + fork_out) / 2, layout_fork_y, 0]) fork();
}

// ---- Test Pieces ----

// The children between u0 and u1, below height v1 (a flat Part lies in the
// u-v plane).
module span(u0, u1, v1 = 1000)
    intersection() {
        children();
        translate([u0, -1000, -1]) cube([u1 - u0, v1 + 1000, 1000]);
    }

// Both halves of a joint, side by side: the Rail around its slot and the
// Cross around one of its slots, cut at the web height.
module test_joint() {
    span(-test_joint_len / 2, test_joint_len / 2, wing_z) rail();
    translate([test_joint_len + layout_spacing - rail_y, 0, 0])
        span(rail_y - test_joint_len / 2, rail_y + test_joint_len / 2, wing_z) cross();
}

// One Rail end, with its Lip, pocket, finger and jaws, and a whole Fork
// beside it, to try on the real radio.
module test_fork() {
    translate([-test_grip_from, 0, 0]) span(test_grip_from, rail_half_l) rail();
    translate([rail_half_l - test_grip_from + layout_spacing - fork_tine_end, fork_half_w, 0]) fork();
}

// The top of the Cross: both fingers, joined by a band below the web that
// reaches hole_margin past the Rail slots, so it stays stiff and the Fit it
// shows is real; slide it onto the middle of the radio to check face_fit.
module test_face_fit()
    translate([0, -(wing_z - test_face_band), 0]) intersection() {
        cross();
        translate([-cross_finger_out, wing_z - test_face_band, -1]) cube([2 * cross_finger_out, 1000, 1000]);
    }

// The Snap and the Cross tab in their Base slots: a Rail end around one tab and the Cross
// centre around its tab and one side of its notch (top row), and the Base
// around both slots of one Rail end and around the Cross slot (bottom row).
module test_base_snap() {
    l = test_joint_len;
    v1 = snap_prong_l + test_base_h;
    rail_u = [rail_tab_x - l / 2, rail_tab_x + l / 2];
    cross_dx = l + layout_spacing + l / 2;
    translate([-rail_u[0], 0, 0]) span(rail_u[0], rail_u[1], v1) rail();
    translate([cross_dx, 0, 0]) span(-l / 2, cross_notch + l / 4, v1) cross();
    translate([0, -base_half_w - layout_spacing, 0]) {
        translate([-rail_u[0], 0, 0]) span(rail_u[0], rail_u[1]) base();
        translate([cross_dx, 0, 0]) span(-l / 2, l / 2) base();
    }
}

// ---- Selection ----

if (part == "manifest") echo(test_pieces = test_pieces);
else if (part == "assembly") assembly();
else if (part == "layout") layout();
else if (part == "rail") rail();
else if (part == "cross") cross();
else if (part == "base") base();
else if (part == "fork") fork();
else if (part == "test_joint") test_joint();
else if (part == "test_fork") test_fork();
else if (part == "test_face_fit") test_face_fit();
else if (part == "test_base_snap") test_base_snap();
else if (part == "collisions") collisions();
else assert(false, str("Unknown part: ", part));
