include <params.scad>

// --- generic

module rounded_rect(size, r) {
    offset(r = r) offset(delta = -r)
        square(size, center = true);
}

// Rounded box footprint extruded to h, with a chamfer on the bottom edge.
module rounded_block(size, r, h, bottom_chamfer = 0) {
    hull() {
        linear_extrude(eps)
            rounded_rect(size - 2 * [bottom_chamfer, bottom_chamfer], r - bottom_chamfer);
        translate([0, 0, bottom_chamfer])
            linear_extrude(h - bottom_chamfer)
                rounded_rect(size, r);
    }
}

// --- enclosure outlines (2D, board frame)

module cavity_2d(grow = 0) {
    translate(cav_min - [grow, grow]) square(cav_size + 2 * [grow, grow]);
}

// Outside of the walls (rounded corners).
module outer_2d() {
    offset(r = wall_t) cavity_2d();
}

// Walls plus the four corner screw bosses.
module shell_2d() {
    union() {
        outer_2d();
        for (p = boss_xy) translate(p) circle(d = boss_d);
    }
}

// Courtyard of a board part as [[x0, y0], [x1, y1]] (board frame).
function part_box(ref) = esphome_klipper_envmon_part(ref)[5];

// --- mocks

// Bare AM2302 / DHT22: grille faces -Y, pins out of the bottom (z = 0 at the body's base).
module dht22_mock() {
    color("WhiteSmoke") translate([-dht_body[0] / 2, -dht_body[1] / 2, 0]) cube(dht_body);
    color("Silver") for (i = [0:3]) translate([(i - 1.5) * 2.54, 0, -8]) cylinder(d = 0.6, h = 8, $fn = 8);
}
