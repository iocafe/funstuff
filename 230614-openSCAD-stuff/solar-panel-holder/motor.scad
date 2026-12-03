// use <hdim.scad> 
use <anglebar.scad> 


gearbox_l = 4.6;
gearbox_w = 3.2;
gearbox_h = 2.15 + 0.2;
motor_l = 3.08;
motor_d = 2.44;
shaft_x = 1;
shaft_l = 1.4;
thread_x = 0.5;
thread_y = 0.5;
thread_depth = 1;

module motor()
{
    rotate([180,0,90])
    translate([-shaft_x, 0, -gearbox_h/2])
    {
        // Gear box
        difference() {
            translate([gearbox_l/2,0,0])
            cube([gearbox_l,gearbox_w,gearbox_h], center = true);

            translate([thread_x, 
                gearbox_w/2 - thread_y, 
                gearbox_h/2 - thread_depth/2])
            cylinder(d = 0.3, h = thread_depth+0.2, center = true, $fn=20);

            translate([thread_x, 
                -gearbox_w/2 + thread_y, 
                gearbox_h/2 - thread_depth/2])
            cylinder(d = 0.3, h = thread_depth+0.2, center = true, $fn=20);

            translate([gearbox_l - thread_x, 
                gearbox_w/2 - thread_y, 
                gearbox_h/2 - thread_depth/2])
            cylinder(d = 0.3, h = thread_depth+0.2, center = true, $fn=20);

            translate([gearbox_l - thread_x, 
                -gearbox_w/2 + thread_y, 
                gearbox_h/2 - thread_depth/2])
            cylinder(d = 0.3, h = thread_depth+0.2, center = true, $fn=20);
        }
        
        // Motor
        translate([gearbox_l + motor_l/2,0,0])
        rotate([0,90,0])
        cylinder(d = motor_d, h = motor_l, center = true, $fn=20);

        // Shaft
        difference()
        {
            translate([shaft_x,0,gearbox_h/2 + shaft_l/2])
            cylinder(d = 0.6, h = shaft_l, center = true, $fn=20);
        
            translate([shaft_x,0,gearbox_h/2 + shaft_l/2])
            cylinder(d = 0.3, h = shaft_l+0.1, center = true, $fn=20);
        }
    }
}        

module pulley_wheel(diam = 3, bore = 0.6)
{   
    // Gear box
    difference() {
        // translate([gearbox_l/2,0,0])
      cylinder(d = diam, 
            h = 12, center = true, $fn=20);

/*        translate([thread_x, 
            gearbox_w/2 - thread_y, 
            gearbox_h/2 - thread_depth/2])
        cylinder(d = 0.3, h = thread_depth+0.2, center = true, $fn=20);
        */
    }
}

// motor();
pulley_wheel();

