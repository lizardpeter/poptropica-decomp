class Box
{
   var xmax;
   var xmin;
   var ymax;
   var ymin;
   var zmax;
   var zmin;
   function Box(x0, x1, y0, y1, z0, z1)
   {
      this.xmin = x0;
      this.xmax = x1;
      this.ymin = y0;
      this.ymax = y1;
      this.zmin = z0;
      this.zmax = z1;
   }
   function constrain(r)
   {
      if(r.x - r.hwidth < this.xmin)
      {
         r.x = this.xmin + r.hwidth;
      }
      else if(r.x + r.hwidth > this.xmax)
      {
         r.x = this.xmax - r.hwidth;
      }
      if(r.y > this.ymax)
      {
         r.y = this.ymax;
      }
      else if(r.y - r.height < this.ymin)
      {
         r.y = this.ymin + r.height;
      }
      if(r.z - r.hdepth < this.zmin)
      {
         r.z = this.zmin + r.hdepth;
      }
      else if(r.z + r.hdepth > this.zmax)
      {
         r.z = this.zmax - r.hdepth;
      }
   }
}
