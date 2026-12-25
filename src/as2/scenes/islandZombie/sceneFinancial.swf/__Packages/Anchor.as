class Anchor extends MovieClip
{
   function Anchor()
   {
      super();
      if(Anchor.bitmap == null)
      {
         Anchor.bitmap = new flash.display.BitmapData(this.vector._width, this.vector._height, true, 0);
         Anchor.bitmap.draw(this.vector);
      }
      var _loc3_ = this.createEmptyMovieClip("bitClip", 1);
      _loc3_._x = this.vector._x;
      _loc3_._y = this.vector._y;
      _loc3_.attachBitmap(Anchor.bitmap, 1, null, true);
      _loc3_.swapDepths(this.vector);
      this.vector.removeMovieClip();
   }
   function doUpdate()
   {
   }
}
