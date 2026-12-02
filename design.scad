// Starter Design: a box and lid enclosing a circuit board.
// Rename design.scad and design.json together, then replace the geometry.

/* [Selection] */
// What to render: the Assembly for review, the Layout for export, one Part, or a Test Piece.
part = "assembly"; // [assembly, layout, box, lid, test_lid_rim]
// Cut the Assembly in half along X to review Fit inside it
section = false;

/* [Counterpart: circuit board] */
board_size = [60, 40, 1.6];
// Height of the tallest component above the board
board_components_height = 12;

/* [Box] */
wall = 2;
floor_thickness = 2;
// Gap between the board edge and the inner wall
board_side_gap = 1;

/* [Lid] */
lid_thickness = 2;
lip_height = 4;
lip_wall = 1.6;
// Gap between the lid lip and the box inner wall, per side
fit = 0.2;

/* [Test pieces] */
test_piece_size = 15;
test_piece_height = 6;

/* [Hidden] */
test_pieces = ["lid_rim"];
layout_spacing = 5;
eps = 0.01;

inner = [board_size.x + 2 * board_side_gap, board_size.y + 2 * board_side_gap];
outer = inner + [2 * wall, 2 * wall];
box_height = floor_thickness + board_size.z + board_components_height;
lip_outer = inner - [2 * fit, 2 * fit];

assert(fit >= 0 && fit < lip_wall, "fit must be between 0 and lip_wall");
assert(lip_height < board_components_height,
       "Lid lip reaches into the board components");
assert(test_piece_height <= box_height && test_piece_height > lid_thickness,
       "test_piece_height must cover the lid and fit within the box");

// ---- Parts ----

module box() {
    difference() {
        cube([outer.x, outer.y, box_height]);
        translate([wall, wall, floor_thickness])
            cube([inner.x, inner.y, box_height]);
    }
}

// Modelled lip-up; the slicer decides print orientation.
module lid() {
    cube([outer.x, outer.y, lid_thickness]);
    translate([wall + fit, wall + fit, lid_thickness - eps])
        difference() {
            cube([lip_outer.x, lip_outer.y, lip_height + eps]);
            translate([lip_wall, lip_wall, -eps])
                cube([lip_outer.x - 2 * lip_wall, lip_outer.y - 2 * lip_wall, lip_height + 3 * eps]);
        }
}

// ---- Counterparts (stand-ins, preview only) ----

module board() {
    translate([wall + board_side_gap, wall + board_side_gap, floor_thickness]) {
        cube(board_size);
        translate([board_size.x / 4, board_size.y / 4, board_size.z])
            cube([board_size.x / 2, board_size.y / 2, board_components_height]);
    }
}

// ---- Views ----

module assembly() {
    section_cut() {
        color("SteelBlue") box();
        color("Orange")
            translate([0, outer.y, box_height + lid_thickness])
                rotate([180, 0, 0]) lid();
    }
    %section_cut() board();
}

// Keeps the half at y >= outer.y / 2 when `section` is on.
module section_cut() {
    if (section)
        intersection_for_each() children();
    else
        children();
}

module intersection_for_each() {
    for (i = [0 : $children - 1])
        intersection() {
            children(i);
            translate([-outer.x, outer.y / 2, -box_height])
                cube([3 * outer.x, outer.y, 3 * box_height]);
        }
}

module layout() {
    box();
    translate([outer.x + layout_spacing, 0, 0]) lid();
}

// ---- Test Pieces ----

// The lid's corner and the box rim's corner, to check the lid Fit.
module test_lid_rim() {
    corner = [test_piece_size, test_piece_size];
    translate([0, 0, -(box_height - test_piece_height)])
        intersection() {
            box();
            translate([-eps, -eps, box_height - test_piece_height])
                cube([corner.x, corner.y, test_piece_height + eps]);
        }
    translate([test_piece_size + layout_spacing, 0, 0])
        intersection() {
            lid();
            translate([-eps, -eps, -eps])
                cube([corner.x, corner.y, lid_thickness + lip_height + 2 * eps]);
        }
}

// ---- Selection ----

if (part == "manifest") echo(test_pieces = test_pieces);
else if (part == "assembly") assembly();
else if (part == "layout") layout();
else if (part == "box") box();
else if (part == "lid") lid();
else if (part == "test_lid_rim") test_lid_rim();
else assert(false, str("Unknown part: ", part));
