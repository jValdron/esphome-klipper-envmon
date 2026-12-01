// DHT22 holder — sleeve for a bare AM2302 / DHT22 on a cable, mounted in the
// printer enclosure away from the hotend and the exhaust path. The sensor slides
// in from the top with its grille facing the front window; the soldered pins
// and heat-shrink sit in the chamber below, and the cable leaves through the
// bottom, where a zip tie through the slot behind it takes the strain. Two
// ears take M3 screws (or zip ties) to mount it.
//
// Axes: +X across the sensor, front (grille) = -Y, +Z up; z = 0 at the bottom.
// Print back face down (the print orientation lays it on its back).
include <params.scad>
use <common.scad>

module dht22_holder_body() {
    w = dht_outer[0];
    d = dht_outer[1];
    y_front = -dht_in[1] / 2 - dht_lip;     // outer front face
    difference() {
        union() {
            translate([-w / 2, y_front, 0]) cube([w, d, dht_h]);
            // ears on the back face
            for (s = [-1, 1])
                translate([s > 0 ? w / 2 - eps : -w / 2 - dht_ear[0] + eps, y_front + d - dht_ear[1], dht_h / 2 - 6])
                    cube([dht_ear[0], dht_ear[1], 12]);
        }
        // sensor pocket, open at the top
        translate([-dht_in[0] / 2, -dht_in[1] / 2, dht_wall + dht_pin_room]) cube([dht_in[0], dht_in[1], dht_h]);
        // front window over the grille
        translate([-dht_window[0] / 2, y_front - 1, dht_wall + dht_pin_room + 1.5])
            cube([dht_window[0], dht_lip + 2, dht_window[1]]);
        // pin chamber, open to the pocket above
        translate([-dht_in[0] / 2, -dht_in[1] / 2, dht_wall]) cube([dht_in[0], dht_in[1], dht_pin_room + eps]);
        // cable exit
        translate([0, 0, -1]) cylinder(d = dht_cable_d, h = dht_wall + 2);
        // zip-tie slot through the back wall of the chamber, for strain relief
        translate([-4, dht_in[1] / 2 - 1, dht_wall + 2]) cube([8, dht_wall + 2, 3]);
        // ear holes (M3)
        for (s = [-1, 1])
            translate([s * (w / 2 + dht_ear[0] / 2), y_front + d + 1, dht_h / 2])
                rotate([90, 0, 0]) cylinder(d = screw_clr_d, h = dht_ear[1] + 2);
    }
}

// Print orientation: on its back (the ear face), window up.
module dht22_holder() {
    translate([0, 0, dht_outer[1] - dht_lip - dht_in[1] / 2]) rotate([-90, 0, 0]) dht22_holder_body();
}

dht22_holder();
