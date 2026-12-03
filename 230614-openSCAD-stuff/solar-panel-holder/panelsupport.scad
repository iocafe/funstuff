// use <hdim.scad> 
use <anglebar.scad> 
use <pipe.scad> 
use <smallhinge.scad> 


top_spacing = 25;
bottom_spacing = 30;
extra_width = 3; // Extra width added for for panel fixture
extra_length = top_spacing+4; // Extra length to central angle bar fixed to panel
panel_thickness = 2.54;
anglebar_diam = 2.54;
anglebar_t = 0.3;
pipe_diam = 2.0;
pipe_end_d = 4;
hinge_pos = 10;
hinge_dx = 0.15;
hinge_dz = -anglebar_t - 0.1;
hinge_adj = 0.1;
hinge_leaf_length = 4.4; 
turn_hanle_len = 8;

module panelsupport(angle = 0, panel_width=67, panel_height=132)
{
  l = panel_height - top_spacing - bottom_spacing - 2*anglebar_t;
  bl = 6 * hinge_pos + hinge_leaf_length;
    
  translate([-hinge_adj-0.5*anglebar_diam,0,anglebar_diam]) 
  {
  translate([hinge_adj,-l/2 - anglebar_t,-anglebar_diam]) 
  rotate([90,0,90])
  straight_anglebar(bl, anglebar_diam, anglebar_t);
    
  rotate([0, angle, 0])
  translate([-hinge_dx, 0, -hinge_dz])
  {
    hinge_angle = 90-angle;
    
    translate([0,0,0]) 
    anglebar(panel_width + 2 * extra_width, 
        anglebar_diam, anglebar_t);
    
    translate([0,top_spacing-panel_height+bottom_spacing,0]) 
    rotate([0,0,180])
    anglebar(panel_width + 2 * extra_width, 
        anglebar_diam, anglebar_t);
        
    translate([0, -l/2 - anglebar_t, 0]) 
    {
        // Vertical center beam
        translate([-anglebar_diam, extra_length/2, 0]) 
        rotate([180,0,90])
        straight_anglebar(l+extra_length, anglebar_diam, anglebar_t);

        // Turn handle
        translate([0, l/2+extra_length, -turn_hanle_len/2]) 
        rotate([0,90,180])
        straight_anglebar(turn_hanle_len, anglebar_diam, anglebar_t);
        
        // Left and right support pipes
        translate([panel_width/2-pipe_end_d, 0, -pipe_diam/2]) 
        rotate([0,0,90])
        pipe(l, pipe_diam);
        translate([-panel_width/2+pipe_end_d, 0, -pipe_diam/2]) 
        rotate([0,0,90])
        pipe(l, pipe_diam);

        // Hinges
        translate([hinge_dx, hinge_pos, hinge_dz]) 
        rotate([0,180,90])
        smallhinge(hinge_angle);
        translate([hinge_dx, 3*hinge_pos, hinge_dz]) 
        rotate([0,180,90])
        smallhinge(hinge_angle);
        translate([hinge_dx, -hinge_pos, hinge_dz]) 
        rotate([0,180,90])
        smallhinge(hinge_angle);
        translate([hinge_dx, -3*hinge_pos, hinge_dz]) 
        rotate([0,180,90])
        smallhinge(hinge_angle);
    }

    // Top horizontal support pipe
    /* translate([0, -2*pipe_diam, -1.5*pipe_diam]) 
    pipe(panel_width-2*pipe_end_d+pipe_diam, pipe_diam); */


    // Solar panel placeholder
    {
        color([0,0,0.5,0.2])
        translate([0,
            top_spacing - panel_height/2,
            panel_thickness/2]) 
        cube([panel_width, 
            panel_height, 
            panel_thickness], center = true);
    }
  }
  }
}        

panelsupport(-20);