class Beam extends MovieClip
{
   var bitClip;
   var vector;
   static var bitmap;
   var id = "hit";
   var funcName = "platformHit";
   var friction = 0.7;
   function Beam()
   {
      super();
      if(bitmap == null)
      {
         bitmap = new flash.display.BitmapData(this.vector._width,this.vector._height,true,0);
         bitmap.draw(this.vector);
      }
      var _loc3_ = this.createEmptyMovieClip("bitClip",1);
      _loc3_._x = this.vector._x;
      _loc3_._y = this.vector._y;
      _loc3_.attachBitmap(bitmap,1,null,true);
      _loc3_.swapDepths(this.vector);
      this.vector.removeMovieClip();
   }
   function alphaClip()
   {
      this.bitClip._alpha = 6;
   }
}
