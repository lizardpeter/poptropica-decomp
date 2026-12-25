class Nut extends MovieClip
{
   var curHit;
   var high;
   var onEnterFrame;
   var vx;
   var vy;
   var wide;
   function Nut()
   {
      super();
      this.wide = this._width / 2;
      this.high = this._height / 2;
   }
   function init(nut, s)
   {
      var _loc2_ = new flash.geom.Point(0,0);
      nut.localToGlobal(_loc2_);
      this._parent.globalToLocal(_loc2_);
      this._rotation = nut._rotation;
      var _loc4_ = Math.cos(0.017453292519943295 * this._rotation);
      var _loc3_ = Math.sin(0.017453292519943295 * this._rotation);
      if(s > 0)
      {
         this._x = _loc2_.x + this.wide * _loc4_ - this.high * _loc3_;
         this._y = _loc2_.y + this.wide * _loc3_ + this.high * _loc4_;
      }
      else
      {
         this._xscale = -100;
         this._x = _loc2_.x - this.wide * _loc4_ + this.high * _loc3_;
         this._y = _loc2_.y + this.wide * _loc3_ + this.high * _loc4_;
      }
      this.vx = 6 * s;
      this.vy = -2.5;
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      if(this.curHit == null)
      {
         this.vy += 1.5;
      }
      this._x += this.vx;
      this._y += this.vy;
   }
   function testHit(plat)
   {
      if(this.vy < 0)
      {
         return false;
      }
      var _loc3_ = this._x - plat._x;
      if(_loc3_ < - this.wide - plat._width / 2 || _loc3_ > this.wide + plat._width / 2)
      {
         return false;
      }
      var _loc4_ = this._y - plat._y;
      if(Math.abs(_loc4_) > this.high + this.vy)
      {
         return false;
      }
      this._y = plat._y;
      this.vy *= -0.2;
      this.vx *= 0.96;
      if(Math.abs(this.vx) < 1)
      {
         this.vx = 0;
      }
      if(Math.abs(this.vy) < 1)
      {
         this._y = plat._y;
         this.vy = 0;
      }
      return true;
   }
}
