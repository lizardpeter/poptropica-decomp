class MineSwitch extends MovieClip
{
   var onEnterFrame;
   var spinner;
   var tClip;
   var tRotate;
   var canShoot = true;
   var hittable = false;
   var tHittable = false;
   function MineSwitch()
   {
      super();
   }
   function testShoot(b)
   {
      var _loc3_ = b._x - (this._x + this._parent._x);
      var _loc2_ = b._y - (this._y + this._parent._y);
      if(Math.abs(_loc3_) > 40 || Math.abs(_loc2_) > 110)
      {
         return false;
      }
      this.tClip.hittable = this.tHittable;
      this.tClip.rotateTo(this.tRotate);
      this.canShoot = false;
      this.onEnterFrame = this.doSpinner;
      return true;
   }
   function doSpinner()
   {
      this.spinner._rotation += (180 - this.spinner._rotation) / 8;
      if(Math.abs(this.spinner._rotation - 180) < 1 || this.spinner._rotation < 0)
      {
         this.spinner._rotation = 180;
         delete this.onEnterFrame;
      }
   }
}
