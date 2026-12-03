// use <hdim.scad> 
use <anglebar.scad> 
use <roofboot.scad> 
use <pipe.scad> 
use <bolt.scad> 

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

module motor_assembly(angle = 0)
{
    motor();
    
    translate([0,0,-motor_shaft_l
        + pulley_belt_w/2
        + pulley_elbow_w
        + 0.01])
    pulley_wheel(1.4, motor_shaft_t, angle*3.3);
    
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

          translate([anglebar_bar_diam - 1.0,
            anglebar_bar_l/2 
            - anglebar_bar_pos
            - anglebar_bar_diam
            - 1,
            -anglebar_bar_t])
          cylinder(d = 0.8, 
            h = anglebar_bar_t + 0.4,
            center = true, $fn=20);

          translate([-anglebar_bar_diam + 1.0,
            anglebar_bar_l/2 
            - anglebar_bar_pos
            - anglebar_bar_diam
            - 1,
            -anglebar_bar_t])
          cylinder(d = 0.8, 
            h = anglebar_bar_t + 0.4,
            center = true, $fn=20);

          translate([anglebar_bar_diam - 1.0,
            -anglebar_bar_l/2 
            - anglebar_bar_pos
            + anglebar_bar_diam
            + 1,
            -anglebar_bar_t])
          cylinder(d = 0.8, 
            h = anglebar_bar_t + 0.4,
            center = true, $fn=20);

          translate([-anglebar_bar_diam + 1.0,
            -anglebar_bar_l/2 
            - anglebar_bar_pos
            + anglebar_bar_diam
            + 1,
            -anglebar_bar_t])
          cylinder(d = 0.8, 
            h = anglebar_bar_t + 0.4,
            center = true, $fn=20);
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
    straight_anglebar((anglebar_bar_diam
        - anglebar_bar_t)*2, 
        anglebar_bar_diam,
        anglebar_bar_t);
    
    hand_dist = 12;
    hand_offs = 1;
    
    translate([hand_offs,
        -hand_dist,
        0.3])
    hand(angle);
}

module hand(angle = 0)
{
    hand_len = 5;
    hand_d = 1.2;
    fixing_pipe_OD = 2.5;
    bearing_OD = 2.2;
    fixing_pipe_l = 2;
    
    rotate(angle)
    {
        translate([0,0,0.5])
        rotate([0,90,0])
        bearing(false); 
        
        translate([0,0,2.2])
        rotate([0,90,0])
        bearing(false); 
        
        translate([0,0,1.4])
        difference()
        {
            color ("yellow")
            cylinder(d = fixing_pipe_OD, 
                h=fixing_pipe_l, center=true, $fn=20);
            cylinder(d = bearing_OD, 
                h=fixing_pipe_l+0.1, center=true, $fn=20);
        }

        
        translate([0,0,2.9])
        rotate([0,90,0])
        bolt(6.2, 0.6, 3.7, 5.4);

        translate([0,0,-1.3])
        pulley_wheel(4.0, 0.8);
        
        translate([-hand_len/2+hand_d/2,0,-2.5])
        cube([hand_len+2*hand_d,hand_d, hand_d], center = true);
    }
}

 motor_assembly(20);
// motor();
// hand(00);
// pulley_wheel(5, 0.8, 10);


