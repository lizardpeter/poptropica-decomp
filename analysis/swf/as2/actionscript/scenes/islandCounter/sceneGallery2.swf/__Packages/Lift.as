class Lift extends MovieClip
{
   var destA;
   var destH;
   var myChar;
   var onEnterFrame;
   var r;
   var top;
   var user;
   static var DEG_PER_RAD = -57.29577951308232;
   static var NUM_BARS = 4;
   var curA = 0;
   function Lift()
   {
      super();
      this.destH = 0;
      this.destA = 0;
      this.curA = 0;
      this.r = 136;
   }
   function init(c, client)
   {
      this.myChar = c;
      this.user = client;
   }
   function liftBy(h)
   {
      this.destH += h;
      this.destA = Math.asin(this.destH / (NUM_BARS * this.r));
      this.onEnterFrame = this.doLift;
   }
   function doLift()
   {
      if(Math.abs(this.destA - this.curA) < 0.005)
      {
         delete this.onEnterFrame;
         this.curA = this.destA;
      }
      else
      {
         this.curA += (this.destA - this.curA) / 10;
      }
      this.setAngle(this.curA);
   }
   function setHeight(h)
   {
      var _loc2_ = Math.asin(h / (NUM_BARS * this.r));
      if(_loc2_ >= 0 && _loc2_ <= 1.5707963267948966)
      {
         this.destH = h;
         this.curA = _loc2_;
         this.setAngle(_loc2_);
      }
   }
   function setAngle(theta)
   {
      var _loc6_ = this.r * Math.cos(theta);
      var _loc8_ = this.r * Math.sin(theta);
      var _loc7_ = (- _loc6_) / 2;
      var _loc5_ = 0;
      var _loc4_ = theta * DEG_PER_RAD;
      var _loc2_;
      var _loc3_ = 0;
      while(_loc3_ < NUM_BARS)
      {
         _loc2_ = this["bar0_" + _loc3_];
         _loc2_._x = _loc7_;
         _loc2_._y = _loc5_;
         _loc2_._rotation = _loc4_;
         _loc4_ = -180 - _loc4_;
         _loc7_ += _loc6_;
         _loc6_ = - _loc6_;
         _loc2_ = this["bar1_" + _loc3_];
         _loc2_._x = _loc7_;
         _loc2_._y = _loc5_;
         _loc2_._rotation = _loc4_;
         _loc5_ -= _loc8_;
         _loc3_ = _loc3_ + 1;
      }
      this.top._y = _loc5_;
      this.myChar._y = this._y + _loc5_ - this.top._height + 5;
      this.myChar.ground = this.myChar._y;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
}
