// use <hdim.scad> 
use <anglebar.scad> 
use <pipe.scad> 
use <panelsupport.scad> 
use <roofboot.scad> 
use <motor.scad> 

dims = false;
panel_x_step = 97;
panel_center_extra = 15;
pipe_above_hinge = 30;
pipe_below_hinge = 65;
twin_pipe_dist = 2;
turn_hanle_len = 9;
top_spacing = 23;
extra_length = top_spacing+2; // Extra length to central angle bar fixed to panel

anglebar_diam = 2.54;
anglebar_t = 0.3;
pipe_diam = 2.5;
n_panels =  4;
roof_gap = pipe_diam/2;
boot_height = 15;

module panelgrid(north_south_angle = 0,
    east_west_angle = 0)
{
    ver_pipe_l = pipe_above_hinge + pipe_below_hinge;
    

    translate([110, 20, 0])
    rotate([0,0,-90])
    motor_assembly();
    
    connectbar(east_west_angle);

    for (i = [0:n_panels-1]) 
    {
        xtmp =  i * panel_x_step - (n_panels/2 - 0.5) * panel_x_step;
        x = (i < n_panels/2-1 || 
            i > n_panels/2)
            ? xtmp + sign(xtmp) * panel_center_extra
            : xtmp;

        hor_pipe_l = panel_x_step * n_panels 
            + 2*panel_center_extra - panel_x_step+pipe_diam;
        translate([0, pipe_above_hinge, 0]) 
        pipe(hor_pipe_l, pipe_diam);
        translate([0, pipe_above_hinge-twin_pipe_dist, pipe_diam]) 
        pipe(hor_pipe_l, pipe_diam);
       
        // Left and right support pipes
        translate([x, 0, 0]) 
        {
        
            translate([0, pipe_above_hinge-ver_pipe_l/2, 0]) 
            rotate([0,0,90])
            pipe(ver_pipe_l, pipe_diam);
            
            translate([0, 0, -boot_height]) 
            roofboot(boot_height, north_south_angle);
            
            translate([0, 0, roof_gap]) 
            panelsupport(east_west_angle);
        }
    }
}        

module connectbar(angle=0)
{
    l = (n_panels - 1) * panel_x_step + 2 * panel_center_extra + 3;
    
    hl = turn_hanle_len - 2;
    
    dx = -hl*sin(angle);
    dz = -hl*cos(angle);

    translate([/*panel_x_step/2 + */dx, extra_length, anglebar_diam/2 + dz])
    {
      difference()
      {
        rotate([0,180,0])
        straight_anglebar(l, anglebar_diam);

        for (i = [0:n_panels-1]) 
        {
            xtmp = ((i - (n_panels - 1)/2)) * panel_x_step;
            x = (i < n_panels/2-1 || 
                i > n_panels/2)
                ? xtmp + sign(xtmp) * panel_center_extra
                : xtmp;
            
            translate([x,0,-anglebar_diam/2])
            rotate([90,0,0])
            cylinder(d=1.3, h = 3*anglebar_t, center=true, $fn=20);
        }
      }

      for (i = [0:n_panels-1]) 
      {
        xtmp = ((i - (n_panels - 1)/2)) * panel_x_step;
        x = (i < n_panels/2-1 || 
            i > n_panels/2)
            ? xtmp + sign(xtmp) * panel_center_extra
            : xtmp;
        translate([x,-0.5,-anglebar_diam/2])
        rotate([0,0,90])
        bearing();
      }
    }
}


module animate()
{
    northsouth = abs(20*sin(377*$t));
    eastwest = 20*sin(1000*$t);
    rotate([-northsouth, 0, 0])
    translate([0,0, boot_height])
    panelgrid(northsouth, eastwest);
}

// panelgrid(10, 20);
animate();
// connectbar();
