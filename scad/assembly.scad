// Full preview — open in OpenSCAD (not exported to STL).
include <params.scad>
use <common.scad>
use <envmon_base.scad>
use <envmon_lid.scad>
use <dht22_holder.scad>

show_base = true;
show_lid = true;
show_board = true;
show_dht = true;
board_mock = false;  // courtyard boxes instead of KiCad's 3D model
section = false;     // cut away the front half to see inside
explode_mm = 0;

module assembly() {
    if (show_base)
        color("DimGray") envmon_base_body();
    if (show_board)
        translate([0, 0, pcb_z + explode_mm / 2])
            if (board_mock) esphome_klipper_envmon_mock(); else esphome_klipper_envmon_model();
    if (show_lid)
        color("SteelBlue", 0.6) translate([0, 0, base_h + explode_mm]) envmon_lid_body();
    if (show_dht)
        translate([cav_max[0] + 25, 10, 0]) {
            color("LightGray") dht22_holder_body();
            translate([0, 0, dht_wall + dht_pin_room]) dht22_mock();
        }
}

if (section)
    difference() {
        assembly();
        translate([-100, -100, -1]) cube([300, 100 + pcb_size[1] / 2, 200]);
    }
else
    assembly();
