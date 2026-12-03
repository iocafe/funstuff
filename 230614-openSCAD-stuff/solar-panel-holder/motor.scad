// use <hdim.scad> 
use <anglebar.scad> 
use <roofboot.scad> 
use <pipe.scad> 

gearbox_l = 4.6;
gearbox_w = 3.2;
gearbox_h = 2.15 + 0.2;
motor_l = 3.08;
motor_d = 2.44;
motor_shaft_t = 0.6;
motor_shaft_x = 1;
motor_shaft_l = 1.4;
thread_x = 0.5;
thread_y = 0.5;
thread_depth = 1;

pulley_belt_w = 1.0;
pulley_elbow_w = 0.1;
pulley_elbow_t = 0.2;

anglebar_bar_l  = 30;
anglebar_bar_pos  = 5;
anglebar_bar_diam = 1.5*2.54;
anglebar_bar_t  = 0.3;

module motor()
{
    rotate([180,0,90])
    translate([-motor_shaft_x, 0, -gearbox_h/2])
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
            translate([motor_shaft_x, 0,
                gearbox_h/2 + motor_shaft_l/2])
            cylinder(d = motor_shaft_t,
                h = motor_shaft_l, 
                center = true, $fn=20);
        
            translate([motor_shaft_x, 0,
                gearbox_h/2 + motor_shaft_l/2])
            
            cylinder(d = 0.3, 
                h = motor_shaft_l+0.1, 
                center = true, $fn=20);
        }
    }
}        

module pulley_wheel(diam = 3, bore = 0.6, angle = 0)
{   
    // Gear box
    rotate([0,0,angle]) difference() 
    {
      union() 
      {
          color("green")
          {
          cylinder(d = diam, 
                h = pulley_belt_w, center = true, $fn=26);

          translate([0, 0,
            pulley_belt_w/2 
            + pulley_elbow_w/2])
          cylinder(d = diam 
            + 2*pulley_elbow_t, 
            h = pulley_elbow_w, 
            center = true, $fn=26);

          translate([0, 0,
            -pulley_belt_w/2 
            - pulley_elbow_w/2])
          cylinder(d = diam + 2*pulley_elbow_t, 
                h = pulley_elbow_w, center = true, $fn=26);
          }
          
          translate([diam/4, 0, 0])
          {
              color("white")
                cube([diam/2, 0.2, pulley_belt_w
                    + 2*pulley_elbow_w + 0.1], center = true);
          }
      }
      
      cylinder(d = bore, 
        h = pulley_belt_w
        + pulley_elbow_w+0.5, 
        center = true, $fn=20);
    }
}

module motor_assembly()
{
    motor();
    
    translate([0,0,-motor_shaft_l
        + pulley_belt_w/2
        + pulley_elbow_w
        + 0.01])
    pulley_wheel(1.4, motor_shaft_t);
    
    difference()
    {
        union ()
        {
          translate([anglebar_bar_diam,
            -anglebar_bar_pos,
            -anglebar_bar_t])
          rotate([0,0,90])
          straight_anglebar(anglebar_bar_l, 
            anglebar_bar_diam,
            anglebar_bar_t);
        
          translate([-anglebar_bar_diam - 0.05,
            -anglebar_bar_pos,
            -anglebar_bar_t])
          rotate([0,0,-90])
          straight_anglebar(anglebar_bar_l, 
            anglebar_bar_diam,
            anglebar_bar_t);
        }
        
        rotate([0,0,90])        
        translate([-motor_shaft_x,0,0])        
        {
            dx = 2;
            
            hull()
            {
              translate([thread_x - dx, 
                gearbox_w/2 - thread_y, 
                -anglebar_bar_t/2])
              cylinder(d = 0.4, 
                h = anglebar_bar_t + 0.4,
                center = true, $fn=20);

              translate([gearbox_l - thread_x + dx, 
                gearbox_w/2 - thread_y, 
                -anglebar_bar_t/2])
              cylinder(d = 0.4, 
                h = anglebar_bar_t+0.2, 
                center = true, $fn=20);
            }

            hull()
            {
              translate([thread_x - dx, 
                -gearbox_w/2 + thread_y, 
                -anglebar_bar_t/2])
              cylinder(d = 0.4, 
                h = anglebar_bar_t + 0.2, 
                center = true, $fn=20);

              translate([gearbox_l - thread_x + dx, 
                -gearbox_w/2 + thread_y, 
                -anglebar_bar_t/2])
              cylinder(d = 0.4, 
                h = anglebar_bar_t + 0.2, 
                center = true, $fn=20);
            }
        }    
    }
    
    translate([0,
        anglebar_bar_l/2-anglebar_bar_pos,
        0])
    rotate([0,0,180])
    straight_anglebar((anglebar_bar_diam
        - anglebar_bar_t)*2, 
        anglebar_bar_diam,
        anglebar_bar_t);

    translate([0,
        -anglebar_bar_l/2-anglebar_bar_pos,
        0])
//    rotate([0,0,180])
    straight_anglebar((anglebar_bar_diam
        - anglebar_bar_t)*2, 
        anglebar_bar_diam,
        anglebar_bar_t);
}

module handle()
{
    translate([0,0,0.5])
    rotate([0,90,0])
    bearing(); 
    
    translate([0,0,2])
    rotate([0,90,0])
    bearing(); 
    
//    rotate([0,90,0])
//    pipe(1, 2.5, 0.15, false,
//        [0.5,0.68,0.69, 0.7]);
}

motor_assembly();
// motor();
//handle();
// pulley_wheel(5, 0.8, 10);


