// Esphome Klipper Envmon — shared parameters.
//
// Enclosure world frame = the board frame from pcb/esphome-klipper-envmon.scad:
// +X right (USB-C wall), +Y back, front = -Y (connector wall), z = 0 at the
// bottom of the base. All dimensions in mm. No geometry in this file.
include <pcb/esphome-klipper-envmon.scad>

$fn = 96;
eps = 0.02;

// --- board (from KiCad)
pcb_holes = esphome_klipper_envmon_holes;      // [[x, y, drill, ref], ...]
pcb_size = esphome_klipper_envmon_size;           // [100, 70]
pcb_t = esphome_klipper_envmon_thickness;

// --- enclosure
wall_t = 2;
floor_t = 2;
chamfer = 0.6;          // bottom edge, fights elephant foot
pcb_clr = 1.25;         // board edge to inner wall; the DC-005 sits ~1 mm past its footprint, and hand-cut boards run oversize
pcb_lift = 5;           // floor to board bottom: standoff height, room for THT leads + solder
top_clr = 23;           // board top to lid underside; tallest part is the L1 toroid, standing (~20.5)
standoff_d = 7.5;       // board standoffs at the M3 holes (screw clearance through)

// --- lid
lid_t = 2.4;
lid_lip_h = 1.6;        // lip that drops inside the walls to locate the lid
lid_lip_w = 1.2;
lid_lip_clr = 0.3;

// --- screws: M3 from under the base, up through the standoff and the board's
// mounting hole into a heat-set insert in a lid post; clamps base, board and lid.
// Nothing sticks out of the walls and the lid top stays clean.
post_d = 7.5;           // lid posts, down onto the board at its mounting holes
insert_d = 4.0;         // heat-set insert bore (M3, ~4.0 mm)
insert_depth = 6;
screw_clr_d = 3.4;
screw_len = 12;         // M3 x 12 (under-head length)
screw_head_d = 6.2;     // counterbore for M3 button/socket heads, in the base's bottom
screw_head_h = 2.0;     // counterbore depth: the head sits flush (button head ~1.65)

// --- mounting: M3 heat-set inserts in floor bosses, pressed in from the inside,
// so a screw from below (through a shelf, bracket...) pulls each insert against
// the floor under it instead of out of its bore. Positions are a 90 x 37 rectangle
// clear of every through-hole pad on the board (>= 5.6 mm, centre to pad), so the
// bosses can rise to just under the board.
mount_xy = [[5, 15], [95, 15], [5, 52], [95, 52]];  // board frame
mount_boss_d = 7.5;
mount_shoulder = 1.0;   // floor under the insert (5 layers): what the screw pulls against
mount_board_gap = 0.4;  // boss top to board bottom
mount_screw_d = 3.4;    // M3 clearance through the shoulder

// --- cut-outs (heights measured from the board's top face)
xh_open_h = 7.6;        // JST-XH side-entry housing height ~7 mm
xh_open_clr = 0.3;
dc_open_w = 10.5;       // DC-005 face 9 x 11 mm; wider so the plug's overmold reaches in
dc_open_h = 12.8;      // +1: the jack can sit ~0.5 mm proud of the board (not fully seated)
usb_open = [12.5, 7.0]; // USB-C plug overmold, rounded slot
usb_z_above_pcb = 8.5 + 2.5 + 1.0 + 1.6; // female header (socket) + header plastic + Super Mini PCB + half the receptacle
usb_y = esphome_klipper_envmon_part("U1")[2][1]; // USB-C is on the Super Mini's centre line

// --- front-wall labels
connector_labels = [["J1", "24V IN"], ["J2", "PI FAN"], ["J3", "LED"], ["J4", "DHT"]]; // front wall
dc_label = "FAN 12V";  // left wall, over the DC jack
label_size = 2.4;
label_depth = 0.6;

// --- vents
vent_w = 2;
vent_pitch = 4.5;

// --- DHT22 holder (bare AM2302: 15.1 x 25.1 x 7.7 incl. the mounting tab, datasheet)
dht_body = [15.1, 7.7, 25.1];   // W x D x H
dht_fit = 0.35;                 // per side: it slides in from the top
dht_wall = 1.6;
dht_lip = 1.4;                  // front lip that keeps it from falling forward
dht_window = [11.5, 19];        // front opening over the grille
dht_pin_room = 11;              // below the body: pins + solder joints + heat-shrink
dht_cable_d = 4.2;              // cable exit (3-core ~3.5 mm)
dht_ear = [8, 2.4];             // mounting ears, M3
// ======================================================================
// Derived
cav_min = [-pcb_clr, -pcb_clr];
cav_max = pcb_size + [pcb_clr, pcb_clr];
cav_size = cav_max - cav_min;
pcb_z = floor_t + pcb_lift;                // board bottom
pcb_top = pcb_z + pcb_t;
base_h = pcb_top + top_clr;                 // top of the walls, lid sits here
screw_tip_z = screw_head_h + screw_len;    // assembled, from the base's bottom

dht_in = [dht_body[0] + 2 * dht_fit, dht_body[1] + 2 * dht_fit];
dht_outer = [dht_in[0] + 2 * dht_wall, dht_in[1] + dht_wall + dht_lip];
mount_top = pcb_z - mount_board_gap;
mount_insert_depth = mount_top - mount_shoulder;   // takes an M3 x 5.7 insert (~0.1 proud)
dht_h = dht_wall + dht_pin_room + dht_body[2];

assert(screw_tip_z - pcb_top >= 4, "lid screw too short to bite into the post's insert");
assert(screw_tip_z - pcb_top <= insert_depth - 0.3, "lid screw bottoms out in the post's insert");
assert(screw_head_h < floor_t + pcb_lift - 2, "head counterbore leaves too little standoff");
assert((post_d - insert_d) / 2 >= 1.4, "lid post wall too thin around the insert");
assert(mount_insert_depth >= 5.5, "mounting boss too short for an M3 x 5.7 insert");
assert((mount_boss_d - insert_d) / 2 >= 1.4, "mounting boss wall too thin around the insert");
for (m = mount_xy, h = pcb_holes)
    assert(norm(m - [h[0], h[1]]) >= (insert_d + screw_head_d) / 2 + 2,  // bosses may merge, bores may not
           "mounting insert too close to a lid screw");
for (m = mount_xy)
    assert(m[0] - mount_boss_d / 2 >= cav_min[0] && m[0] + mount_boss_d / 2 <= cav_max[0]
           && m[1] - mount_boss_d / 2 >= cav_min[1] && m[1] + mount_boss_d / 2 <= cav_max[1],
           "mounting boss outside the cavity");
assert(lid_lip_h < top_clr - 2, "lid lip hits the tallest parts");

echo(str("envmon enclosure: ", cav_size[0] + 2 * wall_t, " x ", cav_size[1] + 2 * wall_t,
         " x ", base_h + lid_t, " mm"));
