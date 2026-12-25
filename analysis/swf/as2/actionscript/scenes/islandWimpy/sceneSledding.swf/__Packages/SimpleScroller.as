class SimpleScroller extends MovieClip
{
   var WIDTH;
   var bitClip0;
   var bitClip1;
   var mover;
   var onEnterFrame;
   var vectorArt;
   static var PAD = 200;
   var f = 1;
   function SimpleScroller()
   {
      super();
   }
   function init(movingClip, fill, scrollFactor)
   {
      this.mover = movingClip;
      this.WIDTH = this.vectorArt._width;
      if(scrollFactor != null)
      {
         this.f = scrollFactor;
      }
      var _loc2_ = new flash.display.BitmapData(this.WIDTH,this.vectorArt._height,fill,16777215);
      _loc2_.draw(this.vectorArt);
      this.vectorArt._visible = false;
      this.bitClip0 = this.createEmptyMovieClip("bitClip0",2);
      this.bitClip0._x = 0;
      this.bitClip0._y = 0;
      this.bitClip0.attachBitmap(_loc2_,1,null,true);
      this.bitClip1 = this.createEmptyMovieClip("bitClip1",3);
      this.bitClip1._x = this.bitClip0._x + this.WIDTH;
      this.bitClip1._y = this.bitClip0._y;
      this.bitClip1.attachBitmap(_loc2_,1,null,true);
      this.onEnterFrame = this.doUpdate;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doUpdate()
   {
      var _loc2_ = (- this.f) * this.mover.vx;
      this.bitClip0._x += _loc2_;
      this.bitClip1._x += _loc2_;
      if(this.bitClip0._x + this.WIDTH < - PAD)
      {
         this.bitClip0._x = this.bitClip1._x + this.WIDTH;
      }
      else if(this.bitClip1._x + this.WIDTH < - PAD)
      {
         this.bitClip1._x = this.bitClip0._x + this.WIDTH;
      }
   }
}
