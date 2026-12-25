class PointCurve
{
   var pts;
   var ymax;
   function PointCurve(max_y)
   {
      this.ymax = max_y;
      this.pts = [];
   }
   function addPoint(p)
   {
      this.pts.push(p);
   }
   function doUpdate(clip)
   {
      var _loc3_;
      var _loc2_ = this.pts.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.pts[_loc2_];
         _loc3_.y += _loc3_.vy;
         _loc3_.vy += 1.5;
         _loc2_ = _loc2_ - 1;
      }
      if(this.pts.length > 0)
      {
         _loc3_ = this.pts[0];
         if(_loc3_.y > this.ymax)
         {
            false;
            this.pts.shift();
         }
         return true;
      }
      return false;
   }
   function doDraw(clip)
   {
      var _loc5_ = this.pts.length - 1;
      var _loc4_;
      var _loc2_ = this.pts[_loc5_];
      clip.moveTo(_loc2_.x,_loc2_.y);
      var _loc3_ = _loc5_ - 1;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.pts[_loc3_];
         clip.curveTo(_loc2_.x,_loc2_.y,(_loc4_.x + _loc2_.x) / 2,(_loc4_.y + _loc2_.y) / 2);
         _loc2_ = _loc4_;
         _loc3_ = _loc3_ - 1;
      }
   }
}
