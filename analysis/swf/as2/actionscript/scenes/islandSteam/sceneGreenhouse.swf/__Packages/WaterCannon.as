class WaterCannon extends MovieClip
{
   var curBlast;
   var onEnterFrame;
   var r;
   var spout;
   var timer;
   function WaterCannon()
   {
      super();
   }
   function init()
   {
      WaterBlast.Char = _root.scene.char;
      this.curBlast = null;
      this.r = this.spout._y + 2;
      this.timer = 0;
      this.doStart();
   }
   function run()
   {
      var _loc3_ = this._parent.char._x + 6 * this._parent.char.speed - this._x;
      var _loc2_ = this._parent.char._y + 2 * this._parent.char.vSpeed - 80 - this._y;
      var _loc4_ = Math.atan2(_loc2_,_loc3_);
      this._rotation = 57.29577951308232 * _loc4_ - 90;
      var _loc6_;
      var _loc5_;
      var _loc8_;
      var _loc7_;
      if(_loc2_ < -20)
      {
         this.curBlast = null;
      }
      else
      {
         if(this.curBlast == null)
         {
            _loc6_ = this._parent.getNextHighestDepth();
            this.curBlast = this._parent.attachMovie("WaterBlast","w" + _loc6_,_loc6_);
            this.curBlast._x = this._x;
            this.curBlast._y = this._y;
            this.curBlast.init();
         }
         _loc5_ = Math.sqrt(_loc3_ * _loc3_ + _loc2_ * _loc2_);
         _loc8_ = 30 * _loc3_ / _loc5_;
         _loc7_ = 30 * _loc2_ / _loc5_;
         this.curBlast.addPt({x:this.r * Math.cos(_loc4_),y:this.r * Math.sin(_loc4_),vx:_loc8_,vy:_loc7_});
      }
   }
   function doStart()
   {
      this.onEnterFrame = this.run;
   }
   function doStop()
   {
      delete this.onEnterFrame;
      this.curBlast = null;
   }
}
