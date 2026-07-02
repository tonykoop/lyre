// ==========================================
// MakerBench Code-CAD Arena: Greek Lyre
// Display Name: Greek Lyre (13-string, flat-soundboard yoke lyre)
// Seed: 0
// Description: Parametric 13-string Greek Lyre assembly with a flat soundbox,
//              upswept curved arms, a yoke crossbar, bridge, tailpiece, and strings.
// ==========================================

// --- Parametric Design Variables ---
scale_length = 533;       // Scale length in mm (from bridge to crossbar)
string_count = 13;        // Number of strings
soundboard_thick = 3.5;   // Soundboard thickness (range: 3.2 - 4.0 mm)
min_wall = 1.0;           // Minimum wall thickness constraint

// Soundbox Dimensions
box_width = 250;
box_height = 240;
box_depth = 55;
wall_thickness = 5;       // Sturdy side walls for structural support

// Arm Settings
arm_thickness_base = 22;  // Y-thickness at base
arm_thickness_tip = 14;   // Y-thickness at tip
arm_width_base = 14;      // X-width radius at base
arm_width_tip = 8;        // X-width radius at tip

// Crossbar Settings
crossbar_z = 60 + scale_length; // 593 mm Z height
crossbar_len = 340;
crossbar_dia = 20;

// Bridge Settings
bridge_z = 60;
bridge_width = 160;
bridge_y = box_depth/2 + soundboard_thick; // Standing on soundboard front

// Tailpiece Settings
tailpiece_z = 20;
tailpiece_y = box_depth/2 + soundboard_thick + 5;
tailpiece_width = 100;
tailpiece_height = 15;
tailpiece_depth = 12;

// --- Helper Modules ---

// Draws a 3D segment between two points with variable circular profiles
module arm_segment(p1, r1, p2, r2, thick1, thick2) {
    hull() {
        translate([p1[0], 0, p1[1]])
            rotate([90, 0, 0])
            cylinder(h = thick1, r = r1, center = true, $fn=24);
        translate([p2[0], 0, p2[1]])
            rotate([90, 0, 0])
            cylinder(h = thick2, r = r2, center = true, $fn=24);
    }
}

// Draws a 3D line (cylinder) between two points
module line_3d(p1, p2, th = 1.0) {
    v = p2 - p1;
    h = norm(v);
    if (h > 0) {
        translate(p1)
            rotate([0, acos(v[2]/h), atan2(v[1], v[0])])
            cylinder(r = th/2, h = h, $fn = 6);
    }
}

// --- Component Modules ---

// 1. Resonator Soundbox
module soundbox() {
    color("Sienna") {
        difference() {
            // Main outer soundbox body
            translate([0, 0, box_height/2])
                cube([box_width, box_depth, box_height], center = true);
            
            // Hollow interior (open towards the front soundboard side)
            translate([0, wall_thickness/2 + 0.1, box_height/2])
                cube([
                    box_width - 2 * wall_thickness, 
                    box_depth - wall_thickness + 0.2, 
                    box_height - 2 * wall_thickness
                ], center = true);
        }
    }
}

// 2. Soundboard (Flat Resonator Top)
module soundboard() {
    color("NavajoWhite") {
        difference() {
            // Flat Soundboard Plate
            translate([0, box_depth/2 + soundboard_thick/2, box_height/2])
                cube([box_width, soundboard_thick, box_height], center = true);
            
            // Central Circular Soundhole
            translate([0, box_depth/2 + soundboard_thick/2, 140])
                rotate([90, 0, 0])
                cylinder(h = soundboard_thick + 2, r = 25, center = true, $fn=48);
        }
        
        // Decorative Rosette Ring
        translate([0, box_depth/2 + soundboard_thick + 0.2, 140])
            rotate([90, 0, 0])
            difference() {
                cylinder(h = 0.5, r = 29, center = true, $fn=48);
                cylinder(h = 1, r = 27, center = true, $fn=48);
            }
    }
}

// 3. Left Upswept Arm
module arm_left() {
    color("BurlyWood") {
        union() {
            arm_segment([-135, 30], arm_width_base, [-135, 120], arm_width_base * 0.93, arm_thickness_base, arm_thickness_base * 0.95);
            arm_segment([-135, 120], arm_width_base * 0.93, [-138, 220], arm_width_base * 0.86, arm_thickness_base * 0.95, arm_thickness_base * 0.91);
            arm_segment([-138, 220], arm_width_base * 0.86, [-155, 320], arm_width_base * 0.79, arm_thickness_base * 0.91, arm_thickness_base * 0.86);
            arm_segment([-155, 320], arm_width_base * 0.79, [-175, 420], arm_width_base * 0.71, arm_thickness_base * 0.86, arm_thickness_base * 0.82);
            arm_segment([-175, 420], arm_width_base * 0.71, [-150, 520], arm_width_base * 0.64, arm_thickness_base * 0.82, arm_thickness_base * 0.77);
            arm_segment([-150, 520], arm_width_base * 0.64, [-125, crossbar_z], arm_width_tip, arm_thickness_base * 0.77, arm_thickness_tip);
        }
    }
}

// 4. Right Upswept Arm
module arm_right() {
    color("BurlyWood") {
        mirror([1, 0, 0]) {
            union() {
                arm_segment([-135, 30], arm_width_base, [-135, 120], arm_width_base * 0.93, arm_thickness_base, arm_thickness_base * 0.95);
                arm_segment([-135, 120], arm_width_base * 0.93, [-138, 220], arm_width_base * 0.86, arm_thickness_base * 0.95, arm_thickness_base * 0.91);
                arm_segment([-138, 220], arm_width_base * 0.86, [-155, 320], arm_width_base * 0.79, arm_thickness_base * 0.91, arm_thickness_base * 0.86);
                arm_segment([-155, 320], arm_width_base * 0.79, [-175, 420], arm_width_base * 0.71, arm_thickness_base * 0.86, arm_thickness_base * 0.82);
                arm_segment([-175, 420], arm_width_base * 0.71, [-150, 520], arm_width_base * 0.64, arm_thickness_base * 0.82, arm_thickness_base * 0.77);
                arm_segment([-150, 520], arm_width_base * 0.64, [-125, crossbar_z], arm_width_tip, arm_thickness_base * 0.77, arm_thickness_tip);
            }
        }
    }
}

// 5. Crossbar (Yoke) with 13 Tuning Pegs
module crossbar() {
    color("SaddleBrown") {
        // Main cylindrical crossbar spanning the arm tips
        translate([0, 0, crossbar_z])
            rotate([0, 90, 0])
            cylinder(h = crossbar_len, d = crossbar_dia, center = true, $fn=32);
        
        // Left and right decorative end caps
        for (m = [0, 1]) {
            mirror([m, 0, 0]) {
                translate([crossbar_len/2, 0, crossbar_z])
                    rotate([0, 90, 0])
                    cylinder(h = 10, d1 = crossbar_dia, d2 = crossbar_dia * 1.3, center = false, $fn=24);
                translate([crossbar_len/2 + 10, 0, crossbar_z])
                    rotate([0, 90, 0])
                    sphere(d = crossbar_dia * 1.3, $fn=24);
            }
        }
    }
    
    // 13 Individual Tuning Pegs
    color("Ivory") {
        for (i = [0 : string_count - 1]) {
            x = -90 + i * 180 / (string_count - 1);
            translate([x, -3, crossbar_z + 8])
                rotate([-20, 0, 0]) {
                    cylinder(h = 20, d = 5, center = true, $fn=12);
                    translate([0, 0, 10])
                        cube([3, 10, 8], center = true);
                }
        }
    }
}

// 6. Bridge with 13 String Notches
module bridge() {
    color("Peru") {
        // Left support foot
        translate([-60, bridge_y + 4, bridge_z + 4])
            cube([20, 8, 8], center = true);
        // Right support foot
        translate([60, bridge_y + 4, bridge_z + 4])
            cube([20, 8, 8], center = true);
        
        // Vertical support plate
        translate([0, bridge_y + 4, bridge_z + 10])
            cube([140, 4, 10], center = true);
            
        // Main saddle bar
        translate([0, bridge_y + 5, bridge_z + 14])
            rotate([0, 90, 0])
            cylinder(h = bridge_width, d = 8, center = true, $fn=16);
    }
    
    // 13 notches for spacing strings
    color("Black") {
        for (i = [0 : string_count - 1]) {
            x = -72 + i * 144 / (string_count - 1);
            translate([x, bridge_y + 5, bridge_z + 18])
                cube([1.5, 9, 2], center = true);
        }
    }
}

// 7. Tailpiece (Anchors the strings at the base of the soundbox)
module tailpiece() {
    color("SaddleBrown") {
        // Base block
        translate([0, tailpiece_y, tailpiece_z])
            cube([tailpiece_width, tailpiece_depth, tailpiece_height], center = true);
        
        // Metal anchor rod
        translate([0, tailpiece_y + 3, tailpiece_z + 3])
            rotate([0, 90, 0])
            color("Gold")
            cylinder(h = tailpiece_width - 10, d = 4, center = true, $fn=12);
    }
}

// 8. Strings (13 distinct bodies running from tailpiece over bridge to tuning pegs)
module strings() {
    color("LightGray", 0.8) {
        for (i = [0 : string_count - 1]) {
            // String start position at the tailpiece anchor rod
            x_tail = -35 + i * 70 / (string_count - 1);
            y_tail = tailpiece_y + 3;
            z_tail = tailpiece_z + 3;
            
            // String position resting on the bridge saddle
            x_bridge = -72 + i * 144 / (string_count - 1);
            y_bridge = bridge_y + 5;
            z_bridge = bridge_z + 18;
            
            // String termination position at the tuning peg on the crossbar
            x_peg = -90 + i * 180 / (string_count - 1);
            y_peg = -3;
            z_peg = crossbar_z + 8;
            
            // Render lower string segment (Tailpiece to Bridge)
            line_3d([x_tail, y_tail, z_tail], [x_bridge, y_bridge, z_bridge], th = 1.0);
            
            // Render upper string segment (Bridge to Peg)
            line_3d([x_bridge, y_bridge, z_bridge], [x_peg, y_peg, z_peg], th = 1.0);
        }
    }
}

// --- Top-Level Assembly Module ---
module assembly() {
    soundbox();
    soundboard();
    arm_left();
    arm_right();
    crossbar();
    bridge();
    tailpiece();
    strings();
}

// Render the complete lyre assembly
assembly();