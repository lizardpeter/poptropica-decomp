class BitClip extends MovieClip
{
   var bm;
   var bmClip;
   var tx;
   var ty;
   function BitClip()
   {
      super();
   }
   function init(src, dx, dy, remove)
   {
      if(dx == null)
      {
         this.tx = (- clip._width) / 2;
      }
      else
      {
         this.tx = dx;
      }
      if(dy == null)
      {
         this.ty = - clip._height;
      }
      else
      {
         this.ty = dy;
      }
      var _loc3_ = new flash.display.BitmapData(src._width,src._height,true,0);
      var _loc4_ = new flash.geom.Matrix(1,0,0,1,- this.tx,- this.ty);
      _loc3_.draw(src,_loc4_);
      var clip = this.createEmptyMovieClip("bmClip",1);
      clip.attachBitmap(_loc3_,1,null,true);
      clip._x = this.tx;
      clip._y = this.ty;
      this.bm = _loc3_;
      this.bmClip = clip;
      this._x = src._x;
      this._y = src._y;
      if(remove == true)
      {
         this.swapDepths(src);
         src.removeMovieClip();
      }
   }
   function getBitmap()
   {
      return this.bm;
   }
   function setBitmap(bitmap, dx, dy, kill)
   {
      if(kill == true)
      {
         this.bm.dispose();
      }
      if(dx == null)
      {
         this.tx = (- bitmap.width) / 2;
      }
      else
      {
         this.tx = dx;
      }
      if(dy == null)
      {
         this.ty = - bitmap.height;
      }
      else
      {
         this.ty = dy;
      }
      this.bm = bitmap;
      this.bmClip.attachBitmap(bitmap,1,null,true);
      this.bmClip._x = this.tx;
      this.bmClip._y = this.ty;
   }
}
