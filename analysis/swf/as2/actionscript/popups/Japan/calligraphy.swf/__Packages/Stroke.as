class Stroke extends MovieClip
{
   var pts;
   var segLengths;
   var totLength;
   static var Origin = {_x:0,_y:0};
   function Stroke()
   {
      super();
      this.pts = [];
      this.segLengths = [];
      this.totLength = 0;
   }
   function getPercentPt(pct)
   {
      if(this.totLength == 0)
      {
         return Origin;
      }
      var _loc8_ = this.pts.length;
      var _loc4_ = this.pts[0];
      var _loc6_ = this.pts[_loc8_ - 1];
      var _loc7_ = 0;
      var _loc3_ = 100;
      var _loc2_ = 1;
      while(_loc2_ < _loc8_)
      {
         _loc3_ = this.segLengths[_loc2_] / this.totLength;
         if(_loc3_ >= pct)
         {
            _loc6_ = this.pts[_loc2_];
            break;
         }
         _loc4_ = this.pts[_loc2_];
         _loc7_ = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
      pct = (pct - _loc7_) / (_loc3_ - _loc7_);
      return {_x:_loc4_._x + pct * (_loc6_._x - _loc4_._x),_y:_loc4_._y + pct * (_loc6_._y - _loc4_._y)};
   }
   function getTotalLength()
   {
      return this.totLength;
   }
   function getSegLengths()
   {
      return this.segLengths;
   }
   function getPoints()
   {
      return this.pts;
   }
}
