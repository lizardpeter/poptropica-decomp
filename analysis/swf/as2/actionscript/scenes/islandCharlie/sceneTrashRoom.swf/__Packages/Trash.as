class Trash extends MovieClip
{
   var curHit;
   var radius;
   var vectorArt;
   var vx;
   var vy;
   static var Bitmaps;
   function Trash()
   {
      super();
      this.stop();
      if(Bitmaps == null)
      {
         this.makeBitmaps();
      }
      var _loc3_ = this.createEmptyMovieClip("bitClip",1);
      _loc3_.attachBitmap(Bitmaps[Math.floor(Math.random() * Bitmaps.length)],1);
      _loc3_._x = (- _loc3_._width) / 2;
      _loc3_._y = - _loc3_._height;
      _loc3_.swapDepths(this.vectorArt);
      this.vectorArt.removeMovieClip();
      this.vx = this.vy = 0;
      this.radius = this._width / 2;
   }
   function doUpdate()
   {
      if(this.curHit == null)
      {
         this.vy += 1.5;
         this.vy *= 0.96;
         this._rotation -= this._rotation / 4;
      }
      else
      {
         if(this.curHit.speed != null)
         {
            this._x += this.curHit.speed * this.curHit.cos;
         }
         this._rotation += (this.curHit._rotation - this._rotation) / 4;
      }
      this.vx *= 0.96;
      this._x += this.vx;
      this._y += this.vy;
   }
   function testHit(p)
   {
      var _loc3_ = this._x - p._x;
      if(Math.abs(_loc3_) > p.radius)
      {
         return false;
      }
      var _loc4_ = this._y - (p._y + p.tan * _loc3_);
      if(this.hitTest(p) == false)
      {
         return false;
      }
      this._y -= _loc4_;
      this.curHit = p;
      return true;
   }
   function makeBitmaps()
   {
      var _loc2_ = this.vectorArt;
      Bitmaps = [];
      var _loc4_;
      var _loc3_ = 0;
      while(_loc3_ < this._totalframes)
      {
         _loc4_ = new flash.display.BitmapData(_loc2_._width,_loc2_._height,true,0);
         _loc4_.draw(_loc2_);
         Bitmaps.push(_loc4_);
         _loc2_.nextFrame();
         _loc3_ = _loc3_ + 1;
      }
   }
}
