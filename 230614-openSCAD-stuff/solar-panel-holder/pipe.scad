use <hdim.scad> 

default_pipe_diam = 2.54;
default_pipe_t = 0.3;

module pipe(length = 80, 
    pipe_diam = default_pipe_diam, 
    pipe_t = default_pipe_t, 
    dims = false,
    c = [0.5,0.68,0.69, 1.0])
{
    rotate([0,90,0])
    {
        difference()
        {
            color(c) 
            
            cylinder(h = length, 
                d = pipe_diam, 
                center = true, $fn=20);

            cylinder(h =length + 2*pipe_t, 
                d = pipe_diam - 2*pipe_t, 
                center = true, $fn=20);
        }
    }
    if (dims)  {
        hdim(-length/2, length/2, 0, -9);
    }
}        

pipe();