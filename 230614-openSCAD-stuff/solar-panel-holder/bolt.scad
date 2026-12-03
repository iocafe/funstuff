use <washer.scad> 
use <nut.scad> 

module bolt(length = 3.0, nut1_pos = 1, nut2_pos = 2.2, nut3_pos = -1) 
{
    thickness = 0.8;
    hex_diameter = 1.6;
    hex_length = 0.7;
    washer_thickness = 0.18;
    bighole_pos_coeff = 1.4; 
 
    rotate([0,90,0]) 
    {
        color([0.4,0.4,0.8]) {
        cylinder(h=length+hex_length, r=thickness/2, $fn = 12);
        
        translate([0,0,-hex_length]) 
            cylinder(h=hex_length, r=hex_diameter/2, $fn = 6);
        }

        if (nut3_pos > 0) {
            translate([0,0,
                length - nut3_pos 
                + 2*washer_thickness]) 
            rotate([0,-90,0]) {
                washer(0, washer_thickness);
                nut(0);
            }
        }

        if (nut2_pos > 0) {
            translate([0,0,
                length - nut2_pos 
                + 2*washer_thickness]) 
            rotate([0,-90,0]) {
                washer(0, washer_thickness);
                nut(0);
            }
        }
        
        translate([0,0,
            length - nut1_pos
            + 2*washer_thickness]) 
        rotate([0,-90,0]) {
            washer(0, washer_thickness);
            nut(0);
        }
    }
    
    washer(0, washer_thickness);
    
}

bolt();