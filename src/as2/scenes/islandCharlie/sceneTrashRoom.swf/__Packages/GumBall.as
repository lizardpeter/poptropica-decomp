class GumBall extends MovieClip
{
   var isGum = true;
   function GumBall()
   {
      super();
      this.radius = this._width / 2;
      if(GumBall.Image == null)
      {
         this.makeBitmap();
         GumBall.Char = this._parent.char;
      }
      var _loc3_ = this.createEmptyMovieClip("bitClip", 1);
      _loc3_.attachBitmap(GumBall.Image, 1, null, true);
      _loc3_._x = -_loc3_._width / 2;
      _loc3_._y = -_loc3_._height / 2;
      _loc3_.swapDepths(this.vectorArt);
      this.vectorArt.removeMovieClip();
      this.vx = this.vy = 0;
      this.pushable = true;
   }
   function doUpdate(char)
   {
      if(this.pushable)
      {
         if(this.curHit != null && this.curHit.speed != null)
         {
            this.pushable = false;
         }
         else
         {
            this.charPush();
         }
      }
      if(this.curHit == null)
      {
         this.vy += 1.5;
         this.vy *= 0.96;
      }
      else if(this.curHit.speed != null)
      {
         this._x += this.curHit.speed * this.curHit.cos;
      }
      this.vx *= 0.96;
      this._x += this.vx;
      this._y += this.vy;
      this._rotation += this.vx / this.radius * 180 / 3.141592653589793;
   }
   function testHit(p)
   {
      var _loc4_ = this._x - p._x;
      if(Math.abs(_loc4_) > p.radius)
      {
         return false;
      }
      var _loc2_ = this._y - (p._y + _loc4_ * p.tan);
      if(_loc2_ > 4 || _loc2_ < -this.radius)
      {
         return false;
      }
      this._y -= this.radius + _loc2_;
      this.curHit = p;
      return true;
   }
   function charPush()
   {
      var _loc2_ = this._x - GumBall.Char._x;
      if(Math.abs(_loc2_) > this.radius)
      {
         return;
      }
      var _loc3_ = this._y - (GumBall.Char._y - 50);
      if(Math.abs(_loc3_) > this.radius)
      {
         return;
      }
      if(_loc2_ > 0)
      {
         if(GumBall.Char.speed <= 0)
         {
            return;
         }
         GumBall.Char.pushRight = true;
         GumBall.Char._x = this._x - this.radius;
      }
      else
      {
         if(GumBall.Char.speed >= 0)
         {
            return;
         }
         GumBall.Char.pushLeft = true;
         GumBall.Char._x = this._x + this.radius;
      }
      GumBall.Char.speed *= 0.8;
      this.vx += GumBall.Char.speed / 2;
   }
   function makeBitmap()
   {
      var _loc2_ = this.vectorArt;
      var _loc3_ = new flash.display.BitmapData(_loc2_._width, _loc2_._height, true, 0);
      _loc3_.draw(_loc2_);
      GumBall.Image = _loc3_;
   }
}
