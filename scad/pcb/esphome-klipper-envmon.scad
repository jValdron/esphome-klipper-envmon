// Generated from pcb/esphome-klipper-envmon.kicad_pcb by tools/kicad2scad.py. Do not edit: change the
// board in KiCad and run `make`.
//
// Board frame: origin at the lower-left of the outline's bounding box, +X right,
// +Y up (KiCad's -Y), z = 0 on the bottom face, z = thickness on the top face.

esphome_klipper_envmon_size = [100, 70];
esphome_klipper_envmon_thickness = 1.6;

// Outer Edge.Cuts loop (CCW) and inner loops (slots, windows)
esphome_klipper_envmon_outline = [
    [0, 0], [100, 0], [100, 70], [0, 70]
];
esphome_klipper_envmon_cutouts = [];

// Mounting holes: [x, y, drill, ref]
esphome_klipper_envmon_holes = [
    [4, 66, 3.2, "H1"],
    [96, 66, 3.2, "H2"],
    [4, 4, 3.2, "H3"],
    [96, 4, 3.2, "H4"],
];

// Footprints: [ref, value, [x, y], rotation, side, [[x0, y0], [x1, y1]] courtyard,
//              height (footprint field "Height", mm) or undef, footprint, mounting hole?]
esphome_klipper_envmon_parts = [
    ["C1", "100uF 35V", [21, 37.75], 270, "top", [[16.75, 31.75], [25.25, 40.25]], 13, "Capacitor_THT:CP_Radial_D8.0mm_P3.50mm", false],
    ["C2", "100nF", [92.75, 25.5], 0, "top", [[90.87, 24.52], [94.63, 26.48]], undef, "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder", false],
    ["C3", "100nF", [95.2, 22], 180, "top", [[93.32, 21.02], [97.08, 22.98]], undef, "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder", false],
    ["C4", "100nF", [84, 14.5], 270, "top", [[83.02, 12.62], [84.98, 16.38]], undef, "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder", false],
    ["D1", "1N5819", [47.5, 15], 0, "top", [[45.9, 13.4], [53.93, 16.6]], undef, "Diode_THT:D_DO-41_SOD81_P5.08mm_Vertical_AnodeUp", false],
    ["D2", "1N5819", [27.5, 39], 0, "top", [[25.9, 37.4], [33.93, 40.6]], undef, "Diode_THT:D_DO-41_SOD81_P5.08mm_Vertical_AnodeUp", false],
    ["F1", "PTC 1A", [24, 12], 90, "top", [[22.5, 9.25], [25.5, 19.75]], undef, "Capacitor_THT:C_Disc_D10.0mm_W2.5mm_P5.00mm", false],
    ["F2", "PTC 1A", [29, 12], 90, "top", [[27.5, 9.25], [30.5, 19.75]], undef, "Capacitor_THT:C_Disc_D10.0mm_W2.5mm_P5.00mm", false],
    ["H1", "M3", [4, 66], 0, "top", [[0.55, 62.55], [7.45, 69.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["H2", "M3", [96, 66], 0, "top", [[92.55, 62.55], [99.45, 69.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["H3", "M3", [4, 4], 0, "top", [[0.55, 0.55], [7.45, 7.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["H4", "M3", [96, 4], 0, "top", [[92.55, 0.55], [99.45, 7.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["J1", "24V in", [14, 9], 0, "top", [[11.05, -0.7], [19.45, 11.81]], undef, "Connector_JST:JST_XH_S2B-XH-A_1x02_P2.50mm_Horizontal", false],
    ["J2", "Pi fans 24V", [50, 9], 0, "top", [[47.05, -0.7], [57.95, 11.81]], undef, "Connector_JST:JST_XH_S3B-XH-A_1x03_P2.50mm_Horizontal", false],
    ["J3", "LED bar 24V", [63, 9], 0, "top", [[60.05, -0.7], [70.95, 11.81]], undef, "Connector_JST:JST_XH_S3B-XH-A_1x03_P2.50mm_Horizontal", false],
    ["J4", "DHT22", [76, 9], 0, "top", [[73.05, -0.7], [83.95, 11.81]], undef, "Connector_JST:JST_XH_S3B-XH-A_1x03_P2.50mm_Horizontal", false],
    ["J5", "Exhaust fan 12V", [14, 36], 0, "top", [[0, 29.25], [16, 40.75]], undef, "Connector_BarrelJack:BarrelJack_Horizontal", false],
    ["L1", "220uH 65125", [36, 31.5], 270, "top", [[25.85, 21.8], [46.15, 32.2]], 20.5, "envmon:L_Toroid_Vertical_L20.0mm_W9.5mm_P9.00mm", false],
    ["Q1", "IRLB8721", [55.08, 21], 180, "top", [[47.29, 17.6], [57.79, 22.5]], undef, "Package_TO_SOT_THT:TO-220-3_Vertical", false],
    ["Q2", "IRLB8721", [42.08, 39], 180, "top", [[34.29, 35.6], [44.79, 40.5]], undef, "Package_TO_SOT_THT:TO-220-3_Vertical", false],
    ["R1", "100", [60, 23], 180, "top", [[58.15, 22.05], [61.85, 23.95]], undef, "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder", false],
    ["R2", "100", [47, 41], 180, "top", [[45.15, 40.05], [48.85, 41.95]], undef, "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder", false],
    ["R3", "10k", [60, 19.5], 0, "top", [[58.15, 18.55], [61.85, 20.45]], undef, "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder", false],
    ["R4", "10k", [47, 37.5], 0, "top", [[45.15, 36.55], [48.85, 38.45]], undef, "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder", false],
    ["R5", "33", [65.5, 15], 270, "top", [[64.55, 13.15], [66.45, 16.85]], undef, "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder", false],
    ["R6", "10k", [77.25, 13.5], 180, "top", [[75.4, 12.55], [79.1, 14.45]], undef, "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder", false],
    ["U1", "ESP32-C3 Super Mini", [88.74, 37], 270, "top", [[76.98, 27.5], [100.5, 46.5]], 15, "envmon:ESP32-C3_SuperMini", false],
    ["U2", "LM2596 -> 12V", [34, 57], 0, "top", [[11.75, 45.9], [56.25, 68.1]], 15, "envmon:LM2596_Module", false],
    ["U3", "Mini-360 -> 5V", [78, 61], 90, "top", [[68.5, 54.5], [87.5, 67.5]], 7, "envmon:Mini360_Module", false],
];

function esphome_klipper_envmon_part(ref) =
    let (i = search([ref], esphome_klipper_envmon_parts, 1, 0)[0])
    assert(i != [], str("esphome-klipper-envmon: no footprint ", ref))
    esphome_klipper_envmon_parts[i];

// Board shape, including cutouts (2D)
module esphome_klipper_envmon_outline_2d() {
    difference() {
        polygon(esphome_klipper_envmon_outline);
        for (c = esphome_klipper_envmon_cutouts) polygon(c);
    }
}

// Bare board with mounting holes, z = 0 .. thickness
module esphome_klipper_envmon_board() {
    color("darkgreen") linear_extrude(height = esphome_klipper_envmon_thickness) difference() {
        esphome_klipper_envmon_outline_2d();
        for (h = esphome_klipper_envmon_holes) translate([h[0], h[1]]) circle(d = h[2], $fn = 32);
    }
}

// Board plus a box over each footprint's courtyard ("Height" field, else 3 mm),
// on its side of the board. Quick clearance check without 3D models.
module esphome_klipper_envmon_mock(default_height = 3) {
    esphome_klipper_envmon_board();
    for (p = esphome_klipper_envmon_parts) if (p[5] != undef && !p[8]) {
        h = p[6] == undef ? default_height : p[6];
        color("dimgray")
            translate([p[5][0][0], p[5][0][1], p[4] == "top" ? esphome_klipper_envmon_thickness : -h])
            cube([p[5][1][0] - p[5][0][0], p[5][1][1] - p[5][0][1], h]);
    }
}

// KiCad's 3D view of the board (esphome-klipper-envmon.stl, made by `make` with kicad-cli; not
// committed). Preview / assembly only: don't build printed parts from it.
module esphome_klipper_envmon_model() {
    color("darkgreen") import("esphome-klipper-envmon.stl");
}
