// use <hdim.scad> 
use <anglebar.scad> 
use <bolt.scad> 

boot_length = 130;
boot_extend = 1.2;
bearing_yp = 0.15;
bearing_zp = 0.6;
anglebar_diam = 1.5*2.54;
anglebar_t = 0.4;

fixing_pipe_OD = 2.54;
fixing_pipe_w = 1.0;
bearing_OD = 2.2;
bearing_ID = 0.8;
bearing_w = 0.8;

module roofboot(boot_height = 300, angle = 0)
{
   
    translate([anglebar_diam, 0, 0]) 
    {
        difference()
        {
            rotate([angle,0,0])
            translate([0,
                boot_length * bearing_yp 
                - boot_length/2,
                -anglebar_diam * bearing_zp]) 
            rotate([180,0,90])
            anglebar(boot_length, 
                anglebar_diam, anglebar_t);
            
            rotate([90,0,90]) {
                cylinder(d = bearing_OD, 
                    h=fixing_pipe_w+0.1, 
                    center=true, $fn=20);
            }
        }

        translate([-anglebar_t-anglebar_t/2,0,0]) 
        bearing();
        
        rotate([0,0,180])
        translate([-fixing_pipe_w/2+anglebar_t-0.1,0,0]) 
        bolt();
        
        translate([-fixing_pipe_w-0.8,
            anglebar_diam/2,
            (boot_height+boot_extend)/2-boot_extend]) 
        rotate([0,90,180])
        straight_anglebar(boot_height+boot_extend, 
            anglebar_diam, anglebar_t);
    }   
}        


module bearing(draw_fixing_pipe = true)
{
    rotate([90,0,90]) {
        if (draw_fixing_pipe)
        difference()
        {
            color ("yellow")
            cylinder(d = fixing_pipe_OD, 
                h=fixing_pipe_w, center=true, $fn=20);
            cylinder(d = bearing_OD, 
                h=fixing_pipe_w+0.1, center=true, $fn=20);
        }
        
        difference()
        {
            color ("red")
            cylinder(d = bearing_OD, 
                h=bearing_w, center=true, $fn=20);
            cylinder(d = bearing_ID, 
                h=bearing_w+0.1, center=true, $fn=20);
        }
    }
}

// roofboot(300, 20);
bearing();