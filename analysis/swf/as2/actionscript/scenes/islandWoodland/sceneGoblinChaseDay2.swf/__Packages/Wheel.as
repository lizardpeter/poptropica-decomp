class Wheel extends MovieClip
{
   var omega;
   var radius;
   var vectorArt;
   var vx;
   var vy;
   static var WheelBitmap;
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   function Wheel()
   {
      super();
      var _loc3_;
      if(WheelBitmap == null)
      {
         _loc3_ = new flash.display.BitmapData(this.vectorArt._width,this.vectorArt._height,true,0);
         _loc3_.draw(this.vectorArt);
         WheelBitmap = _loc3_;
      }
      else
      {
         _loc3_ = WheelBitmap;
      }
      var _loc4_ = this.createEmptyMovieClip("bitClip",1);
      _loc4_.attachBitmap(_loc3_,1,null,true);
      _loc4_._x = this.vectorArt._x;
      _loc4_._y = this.vectorArt._y;
      _loc4_.swapDepths(this.vectorArt);
      this.vectorArt.removeMovieClip();
      this.omega = this.vx = this.vy = 0;
      this.radius = _loc3_.width / 2;
      this._rotation = 360 * Math.random();
   }
   function checkHit(mc, forces)
   {
      var _loc7_ = this._x - mc._x;
      var _loc6_ = this._y - mc._y;
      var _loc3_ = mc.cos;
      var _loc2_ = mc.sin;
      var _loc8_ = _loc7_ * _loc3_ + _loc6_ * _loc2_;
      if(Math.abs(_loc8_) > mc.radius)
      {
         return false;
      }
      var _loc9_ = _loc7_ * _loc2_ - _loc6_ * _loc3_;
      if(_loc9_ > this.radius)
      {
         return false;
      }
      var _loc5_ = this.vx * _loc2_ - this.vy * _loc3_;
      if(_loc5_ < -1)
      {
         forces.fx -= 1 * _loc5_ * _loc2_;
         forces.fy += 1 * _loc5_ * _loc3_;
      }
      this.omega = (this.vx * _loc3_ + this.vy * _loc2_) / this.radius;
      return true;
   }
   function doUpdate(falling)
   {
      if(falling == true)
      {
         this.omega *= 0.98;
      }
      this._rotation += DEG_PER_RAD * this.omega;
   }
}
