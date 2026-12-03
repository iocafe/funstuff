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

