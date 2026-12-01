// Generated from pcb/esphome-klipper-envmon.kicad_pcb by tools/kicad2scad.py. Do not edit: change the
// board in KiCad and run `make`.
//
// Board frame: origin at the lower-left of the outline's bounding box, +X right,
// +Y up (KiCad's -Y), z = 0 on the bottom face, z = thickness on the top face.

esphome_klipper_envmon_size = [80, 60];
esphome_klipper_envmon_thickness = 1.6;

// Outer Edge.Cuts loop (CCW) and inner loops (slots, windows)
esphome_klipper_envmon_outline = [
    [0, 0], [80, 0], [80, 60], [0, 60]
];
esphome_klipper_envmon_cutouts = [];

// Mounting holes: [x, y, drill, ref]
esphome_klipper_envmon_holes = [
    [4, 56, 3.2, "H1"],
    [76, 56, 3.2, "H2"],
    [4, 4, 3.2, "H3"],
    [76, 4, 3.2, "H4"],
];

// Footprints: [ref, value, [x, y], rotation, side, [[x0, y0], [x1, y1]] courtyard,
//              height (footprint field "Height", mm) or undef, footprint, mounting hole?]
esphome_klipper_envmon_parts = [
    ["D1", "1N5819", [40, 24], 0, "top", [[38.4, 22.4], [46.43, 25.6]], undef, "Diode_THT:D_DO-41_SOD81_P5.08mm_Vertical_AnodeUp", false],
    ["D2", "1N5819", [19, 33.5], 0, "top", [[17.4, 31.9], [25.43, 35.1]], undef, "Diode_THT:D_DO-41_SOD81_P5.08mm_Vertical_AnodeUp", false],
    ["F1", "PTC 1A", [19, 13], 90, "top", [[17.5, 10.25], [20.5, 20.75]], undef, "Capacitor_THT:C_Disc_D10.0mm_W2.5mm_P5.00mm", false],
    ["F2", "PTC 1A", [23, 13], 90, "top", [[21.5, 10.25], [24.5, 20.75]], undef, "Capacitor_THT:C_Disc_D10.0mm_W2.5mm_P5.00mm", false],
    ["H1", "M3", [4, 56], 0, "top", [[0.55, 52.55], [7.45, 59.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["H2", "M3", [76, 56], 0, "top", [[72.55, 52.55], [79.45, 59.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["H3", "M3", [4, 4], 0, "top", [[0.55, 0.55], [7.45, 7.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["H4", "M3", [76, 4], 0, "top", [[72.55, 0.55], [79.45, 7.45]], undef, "MountingHole:MountingHole_3.2mm_M3", true],
    ["J1", "24V in", [11, 9], 0, "top", [[8.05, -0.7], [16.45, 11.81]], undef, "Connector_JST:JST_XH_S2B-XH-A_1x02_P2.50mm_Horizontal", false],
    ["J2", "Pi fans 24V", [41, 9], 0, "top", [[38.05, -0.7], [48.95, 11.81]], undef, "Connector_JST:JST_XH_S3B-XH-A_1x03_P2.50mm_Horizontal", false],
    ["J3", "LED bar 24V", [52, 9], 0, "top", [[49.05, -0.7], [59.95, 11.81]], undef, "Connector_JST:JST_XH_S3B-XH-A_1x03_P2.50mm_Horizontal", false],
    ["J4", "DHT22", [63, 9], 0, "top", [[60.05, -0.7], [70.95, 11.81]], undef, "Connector_JST:JST_XH_S3B-XH-A_1x03_P2.50mm_Horizontal", false],
    ["J5", "Exhaust fan 12V", [14, 31], 0, "top", [[0, 24.25], [16, 35.75]], undef, "Connector_BarrelJack:BarrelJack_Horizontal", false],
    ["Q1", "IRLB8721", [40, 18], 0, "top", [[37.29, 16.5], [47.79, 21.4]], undef, "Package_TO_SOT_THT:TO-220-3_Vertical", false],
    ["Q2", "IRLB8721", [19, 27], 0, "top", [[16.29, 25.5], [26.79, 30.4]], undef, "Package_TO_SOT_THT:TO-220-3_Vertical", false],
    ["R1", "100", [50, 18], 0, "top", [[48.5, 16.5], [53.59, 19.5]], undef, "Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P2.54mm_Vertical", false],
    ["R2", "100", [29, 27], 0, "top", [[27.5, 25.5], [32.59, 28.5]], undef, "Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P2.54mm_Vertical", false],
    ["R3", "10k", [50, 23], 0, "top", [[48.5, 21.5], [53.59, 24.5]], undef, "Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P2.54mm_Vertical", false],
    ["R4", "10k", [29, 33], 0, "top", [[27.5, 31.5], [32.59, 34.5]], undef, "Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P2.54mm_Vertical", false],
    ["R5", "330", [55, 14], 0, "top", [[53.5, 12.5], [58.59, 15.5]], undef, "Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P2.54mm_Vertical", false],
    ["R6", "10k", [68.88, 17], 0, "top", [[67.38, 15.5], [72.47, 18.5]], undef, "Resistor_THT:R_Axial_DIN0207_L6.3mm_D2.5mm_P2.54mm_Vertical", false],
    ["U1", "ESP32-C3 Super Mini", [68.74, 30], 270, "top", [[56.98, 20.5], [80.5, 39.5]], 6.5, "envmon:ESP32-C3_SuperMini", false],
    ["U2", "LM2596 -> 12V", [30.5, 48], 0, "top", [[8.25, 36.9], [52.75, 59.1]], 15, "envmon:LM2596_Module", false],
    ["U3", "Mini-360 -> 5V", [62.5, 53], 90, "top", [[53, 46.5], [72, 59.5]], 7, "envmon:Mini360_Module", false],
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
