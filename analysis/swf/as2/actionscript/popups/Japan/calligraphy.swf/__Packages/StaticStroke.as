class StaticStroke extends Stroke
{
   var p0;
   var pts;
   var segLengths;
   var totLength;
   function StaticStroke()
   {
      super();
      this.totLength = 0;
      var _loc7_;
      var _loc6_;
      var _loc0_;
      var _loc5_ = this.pts[0] = this.p0;
      var _loc4_ = 1;
      var _loc3_ = this["p" + _loc4_];
      this.segLengths[0] = 0;
      while(_loc3_ != null)
      {
         this.pts[_loc4_] = _loc3_;
         _loc7_ = _loc3_._x - _loc5_._x;
         _loc6_ = _loc3_._y - _loc5_._y;
         this.segLengths[_loc4_] = this.totLength += Math.sqrt(_loc7_ * _loc7_ + _loc6_ * _loc6_);
         _loc4_ = _loc4_ + 1;
         _loc5_ = _loc3_;
         _loc3_ = this["p" + _loc4_];
      }
   }
}
