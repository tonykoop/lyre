// Greek 13-string "Wandering Lyre" style yoke lyre
// Elongated body, straight round arms extending through the soundbox,
// ergonomic thigh-cradle base (groove axis runs left-right across the bottom).
// Front face is +Z (model lies on its back for printing).

include <BOSL2/std.scad>
include <BOSL2/beziers.scad>
include <BOSL2/skin.scad>

/* [Strings & Scale] */
// Number of strings (tuning positions on crossbar and bridge)
string_count = 13;          // [4:1:16]
// Vibrating string length from crossbar to bridge
scale_length_mm = 533;      // [300:1:700]
// Show thin display strings
show_strings = true;
// Display string diameter
string_diameter = 1.2;      // [0.6:0.1:2.5]

/* [Soundbox] */
// Overall width of the soundbox body
soundbox_width = 420;       // [280:5:600]
// Height of the elongated soundbox body
soundbox_height = 480;      // [300:5:620]
// Depth of the shallow resonator
soundbox_depth = 60;        // [30:2:120]
// Wall thickness of the resonator rim
soundbox_wall_thickness = 9; // [4:0.5:16]
// Flat soundboard plate thickness
soundboard_thickness = 3.5; // [3.2:0.1:4]
// Radius of the two sound holes
sound_hole_radius = 18;     // [8:1:35]

/* [Thigh Cradle] */
// Carve a concave cylindrical dome into the base to hug the player's thigh
enable_thigh_cradle = true;
// Radius of the thigh the cradle wraps around
thigh_radius = 70;          // [40:1:120]
// How deep the concave cradle cuts into the base
thigh_cradle_depth = 28;    // [10:1:45]

/* [Arms & Yoke] */
// Overall instrument height
overall_height = 860;       // [600:5:1100]
// Diameter of the straight round arms
arm_diameter = 34;          // [20:1:55]
// Outward splay angle of the straight arms
arm_splay_angle = 5;        // [0:0.5:15]
// Ball finial size factor at the arm tips
arm_finial_scale = 1.5;     // [1:0.05:2.2]
// How far above the thigh cradle the arms reach inside the body
arm_bottom_y = 42;          // [30:1:200]
// Crossbar (yoke) diameter
crossbar_diameter = 24;     // [14:1:40]
// Crossbar length across the arm tips
crossbar_length = 470;      // [320:5:650]
// Spread of the 13 tuning positions on the crossbar
crossbar_string_span = 290; // [180:5:420]
// Tuning pin length
tuning_pin_length = 16;     // [8:1:30]

/* [Bridge & Tailpiece] */
// Bridge height above the soundboard
bridge_height = 24;         // [12:1:40]
// Spread of the string notches at the tailpiece
tailpiece_string_span = 170; // [110:5:280]
// Tailpiece plate height above soundboard
tailpiece_thickness = 9;    // [5:1:16]

/* [Colors] */
body_color = "#A9662F";
soundboard_color = "#C68A50";
arm_color = "#9C5A28";
crossbar_color = "#7A431C";
bridge_color = "#D8B98A";
tailpiece_color = "Silver";
pin_color = "Silver";
string_color = "WhiteSmoke";

/* [Hidden] */
$fn = 48;

// ---------- derived dimensions ----------
soundboard_z_bottom = soundbox_depth;
soundboard_z_top    = soundbox_depth + soundboard_thickness;

crossbar_y  = overall_height - 80;
bridge_y    = crossbar_y - scale_length_mm;
tailpiece_y = 65;

bulge_radius   = soundbox_width * 0.20;
bulge_center_x = soundbox_width / 2 - bulge_radius;
bulge_center_y = soundbox_height * 0.62;
base_radius    = soundbox_width * 0.145;
base_center_x  = soundbox_width * 0.17;

// arms pass through the whole body, from just above the cradle to the tips
arm_base_x = bulge_center_x * 0.9;
arm_tip_y  = overall_height - arm_diameter * arm_finial_scale / 2;
arm_length = (arm_tip_y - arm_bottom_y) / cos(arm_splay_angle);

crossbar_z = soundbox_depth / 2;

// string attachment heights (Z)
string_z_crossbar = crossbar_z + crossbar_diameter / 2 + 8;
bridge_top_z      = soundboard_z_top + bridge_height;
string_z_bridge   = bridge_top_z - 2;
string_z_tail     = soundboard_z_top + tailpiece_thickness - 2;

// string X positions
function string_x_crossbar(i) =
    -crossbar_string_span / 2 + i * crossbar_string_span / (string_count - 1);
function string_x_tail(i) =
    -tailpiece_string_span / 2 + i * tailpiece_string_span / (string_count - 1);
bridge_lerp_t = (crossbar_y - bridge_y) / (crossbar_y - tailpiece_y);
function string_x_bridge(i) =
    string_x_crossbar(i) + (string_x_tail(i) - string_x_crossbar(i)) * bridge_lerp_t;

bridge_spread = abs(string_x_bridge(string_count - 1) - string_x_bridge(0));

// ---------- helpers ----------
module strand(p1, p2, d) {
    hull() {
        translate(p1) sphere(d = d, $fn = 16);
        translate(p2) sphere(d = d, $fn = 16);
    }
}

// concave cylindrical dome hugging the thigh; groove axis runs along X (width)
module thigh_cradle_cut() {
    translate([0, thigh_cradle_depth - thigh_radius, soundbox_depth / 2])
        rotate([0, 90, 0])
            cylinder(h = soundbox_width + 40, r = thigh_radius, center = true, $fn = 96);
}

// ---------- soundbox ----------
module soundbox_outline() {
    hull() {
        for (s = [-1, 1]) {
            translate([s * bulge_center_x, bulge_center_y]) circle(bulge_radius);
            translate([s * base_center_x, base_radius]) circle(base_radius);
        }
    }
}

module soundbox() {
    difference() {
        linear_extrude(soundbox_depth) soundbox_outline();
        // shallow resonating cavity, open toward the soundboard
        translate([0, 0, 6])
            linear_extrude(soundbox_depth)
                offset(-soundbox_wall_thickness) soundbox_outline();
        if (enable_thigh_cradle) thigh_cradle_cut();
    }
}

module soundboard() {
    difference() {
        translate([0, 0, soundboard_z_bottom])
            linear_extrude(soundboard_thickness)
                difference() {
                    soundbox_outline();
                    for (s = [-1, 1])
                        translate([s * bulge_center_x * 0.72, soundbox_height * 0.72])
                            circle(sound_hole_radius);
                }
        if (enable_thigh_cradle) thigh_cradle_cut();
    }
}

// ---------- straight round arms extending through the body ----------
module arm() {
    translate([arm_base_x, arm_bottom_y, crossbar_z])
        rotate([0, 0, -arm_splay_angle]) {
            rotate([-90, 0, 0])
                cylinder(h = arm_length, d = arm_diameter);
            // rounded lower end inside the body base
            sphere(d = arm_diameter);
            // ball finial at the tip
            translate([0, arm_length, 0])
                sphere(d = arm_diameter * arm_finial_scale);
        }
}

module left_arm()  { mirror([1, 0, 0]) arm(); }
module right_arm() { arm(); }

// ---------- crossbar (yoke) with 13 tuning positions ----------
module crossbar() {
    translate([0, crossbar_y, crossbar_z]) {
        rotate([0, 90, 0])
            cylinder(h = crossbar_length, d = crossbar_diameter, center = true);
        // rounded ends
        for (s = [-1, 1])
            translate([s * crossbar_length / 2, 0, 0])
                sphere(d = crossbar_diameter);
    }
}

module tuning_pins() {
    for (i = [0 : string_count - 1])
        translate([string_x_crossbar(i), crossbar_y, crossbar_z])
            cylinder(h = crossbar_diameter / 2 + tuning_pin_length, d = 7);
}

// ---------- bridge with 13 string notches ----------
module bridge() {
    translate([0, bridge_y, soundboard_z_top])
        difference() {
            union() {
                prismoid(size1 = [bridge_spread + 36, 18],
                         size2 = [bridge_spread + 22, 6],
                         h = bridge_height);
                // small feet
                for (s = [-1, 1])
                    translate([s * (bridge_spread / 2 + 10), 0, 3])
                        cube([16, 22, 6], center = true);
            }
            for (i = [0 : string_count - 1])
                translate([string_x_bridge(i), 0, bridge_height])
                    cube([2.4, 20, 5], center = true);
        }
}

// ---------- tailpiece with 13 string positions ----------
module tailpiece() {
    translate([0, tailpiece_y, soundboard_z_top]) {
        difference() {
            translate([0, 0, tailpiece_thickness / 2])
                cube([tailpiece_string_span + 50, 26, tailpiece_thickness], center = true);
            for (i = [0 : string_count - 1])
                translate([string_x_tail(i), 6, tailpiece_thickness])
                    cube([2.2, 14, 5], center = true);
        }
        // anchor pins
        for (i = [0 : string_count - 1])
            translate([string_x_tail(i), -6, 0])
                cylinder(h = tailpiece_thickness + 5, d = 4.5);
    }
}

// ---------- display strings ----------
module strings() {
    for (i = [0 : string_count - 1]) {
        strand([string_x_crossbar(i), crossbar_y, string_z_crossbar],
               [string_x_bridge(i),   bridge_y,   string_z_bridge],
               string_diameter);
        strand([string_x_bridge(i),   bridge_y,   string_z_bridge],
               [string_x_tail(i),     tailpiece_y, string_z_tail],
               string_diameter);
    }
}

// ---------- assembly ----------
color(body_color)       soundbox();
color(soundboard_color) soundboard();
color(arm_color)        left_arm();
color(arm_color)        right_arm();
color(crossbar_color)   crossbar();
color(pin_color)        tuning_pins();
color(bridge_color)     bridge();
color(tailpiece_color)  tailpiece();
if (show_strings) color(string_color) strings();

