class Bat extends MovieClip
{
   var onEnterFrame;
   var t;
   var vx;
   var vy;
   var wing1;
   var wing2;
   var canShoot = true;
   function Bat()
   {
      super();
      this.wing2._xscale *= -1;
      this.t = 0;
      this.onEnterFrame = this.doMove;
   }
   function testShoot(b)
   {
      var _loc3_ = b._x - this._x;
      var _loc2_ = b._y - this._y;
      if(_loc3_ * _loc3_ + _loc2_ * _loc2_ > 900)
      {
         return false;
      }
      this.vy = 0;
      this.vx = -2;
      this.canShoot = false;
      this.onEnterFrame = this.doDie;
      return true;
   }
   function doDie()
   {
      this._rotation += (180 - this._rotation) / 16;
      this._x += this.vx;
      this._y += this.vy;
      this.vx -= 0.5;
      this.vy += 1.5;
      if(this._parent.sy + this._y > this._parent.VIS_HEIGHT)
      {
         this.removeMovieClip();
      }
   }
   function doMove()
   {
      this.t += 0.1;
      this.wing1._rotation = 40 * Math.sin(6 * this.t);
      this.wing2._rotation = - this.wing1._rotation;
      this._x -= 6 + Math.cos(this.t);
      this._y += 4 * Math.sin(this.t);
   }
}
