class RepeatScroller
{
   var HEIGHT;
   var WIDTH;
   var bitClip0;
   var bitClip1;
   function RepeatScroller(bit0, bit1, w, h)
   {
      this.WIDTH = w;
      this.HEIGHT = h;
      this.bitClip0 = bit0;
      this.bitClip1 = bit1;
   }
   function doBitmap(vector0, vector1, useAlpha)
   {
      var _loc3_;
      if(this.WIDTH == null)
      {
         this.WIDTH = vector0._width;
      }
      if(this.HEIGHT == null)
      {
         this.HEIGHT = vector0._height;
      }
      if(useAlpha == true)
      {
         _loc3_ = new flash.display.BitmapData(this.WIDTH,this.HEIGHT,true,16777215);
      }
      else
      {
         _loc3_ = new flash.display.BitmapData(this.WIDTH,this.HEIGHT,false,16777215);
      }
      _loc3_.draw(vector0);
      this.bitClip0.attachBitmap(_loc3_,1,"always",true);
      this.bitClip0._x = vector0._x;
      this.bitClip0._y = (- this.HEIGHT) / 2;
      this.bitClip0.swapDepths(vector0);
      this.bitClip1.attachBitmap(_loc3_,1,"always",true);
      this.bitClip1._x = vector0._x + this.WIDTH;
      this.bitClip1._y = (- this.HEIGHT) / 2;
      this.bitClip1.swapDepths(vector1);
      vector1._visible = vector0._visible = false;
   }
   function doScroll(dx, px)
   {
      this.bitClip0._x += dx;
      this.bitClip1._x += dx;
      if(px + this.bitClip0._x < - (this.WIDTH + 400))
      {
         this.bitClip0._x = this.bitClip1._x + this.WIDTH;
      }
      else if(px + this.bitClip1._x < - (this.WIDTH + 400))
      {
         this.bitClip1._x = this.bitClip0._x + this.WIDTH;
      }
   }
}
