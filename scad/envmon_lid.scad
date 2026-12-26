// Enclosure lid — flat plate over the base. A lip drops inside the walls to
// locate it; four posts come down onto the board at its mounting holes, with an
// M3 heat-set insert in each tip for the screws coming up from under the base.
// Vent slots over the buck modules and the exhaust filter coil.
//
// Axes: board frame (+X right / USB-C side, +Y back, front = -Y), z = 0 at
// the lid's underside, which sits on the base's walls (assembly: z = base_h).
// Print top face down (the print orientation flips it).
include <params.scad>
use <common.scad>

module envmon_lid_body() {
    difference() {
        union() {
            linear_extrude(lid_t) outer_2d();
            // locating lip
            translate([0, 0, -lid_lip_h]) linear_extrude(lid_lip_h + eps) difference() {
                cavity_2d(grow = -lid_lip_clr);
                cavity_2d(grow = -lid_lip_clr - lid_lip_w);
            }
            // posts, down to the board's top face
            for (h = pcb_holes)
                translate([h[0], h[1], -top_clr]) cylinder(d = post_d, h = top_clr + eps);
        }
        for (h = pcb_holes)
            translate([h[0], h[1], -top_clr - eps]) cylinder(d = insert_d, h = insert_depth + eps);
        vents();
    }
}

// Slots over the bucks (U2, U3) and the exhaust filter coil (L1).
module vents() {
    for (r = ["U2", "U3", "L1"]) {
        b = part_box(r);
        n = max(1, floor((b[1][0] - b[0][0] - 4) / vent_pitch));
        x0 = (b[0][0] + b[1][0]) / 2 - (n - 1) * vent_pitch / 2;
        for (i = [0:n - 1])
            translate([x0 + i * vent_pitch - vent_w / 2, b[0][1] + 2, -1])
                cube([vent_w, b[1][1] - b[0][1] - 4, lid_t + 2]);
    }
}

// Print orientation: flipped, top face on the bed.
module envmon_lid() {
    translate([0, 0, lid_t]) mirror([0, 0, 1]) envmon_lid_body();
}

envmon_lid();
