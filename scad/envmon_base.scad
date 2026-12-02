// Enclosure base — tray for the envmon board. The board sits on four standoffs
// at its mounting holes; four M3 screws come up from underneath (heads flush in
// the bottom), through the standoffs and the board, into inserts in the lid's
// posts, clamping the lot. The 24V input and the three 3-pin JST-XH connectors
// come out of the front wall, the 12V DC jack out of the left wall, the
// ESP32-C3's USB-C out of the right wall. Four more bosses in the floor take
// M3 inserts (pressed in from inside) for screwing the box down from below. Every cut-out and standoff comes
// from the board (pcb/esphome-klipper-envmon.scad): move a part in KiCad, run
// `make`, and the case follows.
//
// Axes: board frame (+X right / USB-C side, +Y back, front = -Y connector
// wall), z = 0 at the bottom. Print floor down.
include <params.scad>
use <common.scad>

module envmon_base_body() {
    difference() {
        union() {
            difference() {
                // walls, bottom edge chamfered
                hull() {
                    linear_extrude(eps) offset(delta = -chamfer) outer_2d();
                    translate([0, 0, chamfer]) linear_extrude(base_h - chamfer) outer_2d();
                }
                translate([0, 0, floor_t]) linear_extrude(base_h) cavity_2d();
                connector_cuts();
                dc_cut();
                usb_cut();
                back_vents();
                labels();
            }
            standoffs();
            mount_bosses();
        }
        screw_holes();
        mount_holes();
    }
}

module standoffs() {
    for (h = pcb_holes)
        translate([h[0], h[1], floor_t - eps]) cylinder(d = standoff_d, h = pcb_lift + eps);
}

// Lid screws, from the bottom: clearance up through floor and standoff, head
// counterbore in the bottom face.
module screw_holes() {
    for (h = pcb_holes) translate([h[0], h[1], 0]) {
        translate([0, 0, -eps]) cylinder(d = screw_clr_d, h = pcb_z + 2 * eps);
        translate([0, 0, -eps]) cylinder(d = screw_head_d, h = screw_head_h + eps);
    }
}

module mount_bosses() {
    for (m = mount_xy)
        translate([m[0], m[1], floor_t - eps]) cylinder(d = mount_boss_d, h = mount_top - floor_t + eps);
}

// Insert bore from the top down to the shoulder, M3 clearance on through the bottom.
module mount_holes() {
    for (m = mount_xy) translate([m[0], m[1], 0]) {
        translate([0, 0, -eps]) cylinder(d = mount_screw_d, h = mount_shoulder + 2 * eps);
        translate([0, 0, mount_shoulder]) cylinder(d = insert_d, h = mount_insert_depth + eps);
    }
}

// JST-XH side-entry headers, through the front wall.
module connector_cuts() {
    y0 = cav_min[1] - wall_t - 2;
    for (j = ["J1", "J2", "J3", "J4"]) {
        b = part_box(j);   // courtyard = housing + 0.5 mm
        translate([b[0][0] + 0.5 - xh_open_clr, y0, pcb_top - 0.2])
            cube([b[1][0] - b[0][0] - 1 + 2 * xh_open_clr, wall_t + 4, xh_open_h + 0.2]);
    }
}

// DC-005 jack (J5), through the left wall.
module dc_cut() {
    b = part_box("J5");
    cy = (b[0][1] + b[1][1]) / 2;
    translate([cav_min[0] - wall_t - 2, cy - dc_open_w / 2, pcb_top - 0.2])
        cube([wall_t + 4, dc_open_w, dc_open_h + 0.2]);
}

// Engraved names above the openings.
module labels() {
    z = pcb_top + dc_open_h + 2.5;
    for (l = connector_labels) {
        b = part_box(l[0]);
        translate([(b[0][0] + b[1][0]) / 2, cav_min[1] - wall_t + label_depth - eps, z])
            rotate([90, 0, 0]) label_text(l[1]);
    }
    b = part_box("J5");
    translate([cav_min[0] - wall_t + label_depth - eps, (b[0][1] + b[1][1]) / 2, z])
        rotate([90, 0, -90]) label_text(dc_label);
}

module label_text(s) {
    linear_extrude(label_depth + 1)
        text(s, size = label_size, font = "Liberation Sans:style=Bold", halign = "center");
}

module usb_cut() {
    translate([cav_max[0] - 1, usb_y, pcb_top + usb_z_above_pcb])
        rotate([0, 90, 0]) linear_extrude(wall_t + 2)
            rounded_rect([usb_open[1], usb_open[0]], usb_open[1] / 2 - 0.01);
}

// Slots in the back wall, high up (above the modules).
module back_vents() {
    n = floor((cav_size[0] - 16) / vent_pitch);
    x0 = (cav_min[0] + cav_max[0]) / 2 - (n - 1) * vent_pitch / 2;
    for (i = [0:n - 1])
        translate([x0 + i * vent_pitch - vent_w / 2, cav_max[1] - 1, pcb_top + 8])
            cube([vent_w, wall_t + 2, top_clr - 11]);
}

module envmon_base() {
    envmon_base_body();
}

envmon_base();
