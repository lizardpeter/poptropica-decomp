class Sector
{
   var maxAngle;
   var minAngle;
   var objects;
   var walls;
   static var BOTTOM = 1;
   static var LOW = 2;
   static var HIGH = 4;
   function Sector(min, max, w)
   {
      this.minAngle = min;
      this.maxAngle = max;
      this.walls = w;
   }
   function midAngle()
   {
      return (this.minAngle + this.maxAngle) / 2;
   }
   function doMerge(s)
   {
      if(s.objects == null)
      {
         return undefined;
      }
      if(this.objects == null)
      {
         this.objects = s.objects;
      }
      else
      {
         this.objects.concat(s.objects);
         delete s.objects;
      }
   }
   function doSplit(theta)
   {
      var _loc8_ = new Sector(theta,this.maxAngle,this.walls & (~LOW));
      this.maxAngle = theta;
      this.walls &= ~HIGH;
      var _loc3_;
      var _loc2_;
      var _loc5_ = [];
      var _loc6_ = [];
      var _loc4_ = this.objects.length - 1;
      while(_loc4_ >= 0)
      {
         _loc3_ = this.objects[_loc4_];
         _loc2_ = Wheel.DEG_PER_RAD * Math.atan2(_loc3_._y,_loc3_._x);
         _loc2_ = _loc2_ >= 0 ? _loc2_ : _loc2_ + 360;
         if(_loc2_ > theta)
         {
            _loc5_.push(_loc3_);
         }
         else
         {
            _loc6_.push(_loc3_);
         }
         _loc4_ = _loc4_ - 1;
      }
      if(_loc6_.length > 0)
      {
         this.objects = _loc6_;
      }
      if(_loc5_.length > 0)
      {
         _loc8_.objects = _loc5_;
      }
      return _loc8_;
   }
}
