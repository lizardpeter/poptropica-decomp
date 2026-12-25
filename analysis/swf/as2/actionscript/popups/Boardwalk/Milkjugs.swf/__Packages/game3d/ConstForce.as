class game3d.ConstForce
{
   var fx;
   var fy;
   var fz;
   function ConstForce(x, y, z)
   {
      this.fx = x;
      this.fy = y;
      this.fz = z;
   }
   function apply(e)
   {
      var _loc2_ = e.invMass;
      if(_loc2_ == 0)
      {
         return undefined;
      }
      e.acc.doAdd(this.fx / _loc2_,this.fy / _loc2_,this.fz / _loc2_);
   }
}
