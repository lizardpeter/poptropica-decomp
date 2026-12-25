class Ball extends MovieClip
{
   static var DEG_PER_RAD = 57.29577951308232;
   static var RAD_PER_DEG = 0.017453292519943295;
   static var DAMP = 0.98;
   function Ball()
   {
      super();
      if(Ball.Bm == null)
      {
         Ball.MakeBitmap(this);
      }
      var _loc3_ = this.createEmptyMovieClip("temp", 1);
      _loc3_.attachBitmap(Ball.Bm, 1, null, true);
      _loc3_._x = -Ball.Bm.width / 2;
      _loc3_._y = -Ball.Bm.height / 2;
      _loc3_.swapDepths(this.vector);
      this.vector._visible = false;
      this.vector.removeMovieClip();
      _loc3_._name = "vector";
      this.vx = this.vy = 0;
      this.omega = 0;
      this.radius = Ball.Bm.width / 2 + 2;
   }
   function update()
   {
      this._x += this.vx;
      this._y += this.vy;
      this.vx = Ball.DAMP * this.vx;
      this.vy = Ball.DAMP * (this.vy + 1);
      this._rotation += Ball.DEG_PER_RAD * this.omega;
      this.shadow._rotation = -this._rotation;
      this.omega *= Ball.DAMP;
   }
   function bounce(nx, ny, cross, vcross) /*: 6 5 4 0 3 */
   {
      this.vx -= 1.7 * vcross * nx;
      this.vy -= 1.7 * vcross * ny;
      var _loc2_ = nx * this.vy - ny * this.vx - this.omega * this.radius;
      this.omega += _loc2_ / 100;
   }
   static function MakeBitmap(b)
   {
      Ball.Bm = new flash.display.BitmapData(b._width, b._height, true, 0);
      Ball.Bm.draw(b.vector, new flash.geom.Matrix(1, 0, 0, 1, b._width / 2, b._height / 2));
   }
}
