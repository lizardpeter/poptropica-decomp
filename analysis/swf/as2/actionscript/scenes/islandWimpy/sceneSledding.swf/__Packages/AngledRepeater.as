class AngledRepeater extends MovieClip
{
   var WIDTH;
   var bitClip0;
   var bitClip1;
   var cos;
   var mover;
   var onEnterFrame;
   var sin;
   var vectorArt;
   static var PAD = 200;
   var f = 1;
   function AngledRepeater()
   {
      super();
      var _loc3_ = 0.017453292519943295 * this._rotation;
      this.cos = Math.cos(_loc3_);
      this.sin = Math.sin(_loc3_);
   }
   function init(movingClip, fill, scrollFactor)
   {
      this.mover = movingClip;
      this.WIDTH = this.vectorArt._width;
      if(scrollFactor != null)
      {
         this.f = scrollFactor;
      }
      for(var _loc2_ in this.vectorArt)
      {
         if(typeof this.vectorArt[_loc2_] == "movieclip")
         {
            this.vectorArt[_loc2_]._rotation = - this._rotation;
         }
      }
      var _loc3_ = new flash.display.BitmapData(this.WIDTH,this.vectorArt._height,fill,16777215);
      _loc3_.draw(this.vectorArt);
      this.vectorArt._visible = false;
      this.bitClip0 = this.createEmptyMovieClip("bitClip0",0);
      this.bitClip0._x = 0;
      this.bitClip0._y = (- this.vectorArt._height) / 2;
      this.bitClip0.attachBitmap(_loc3_,1,null,true);
      this.bitClip1 = this.createEmptyMovieClip("bitClip1",1);
      this.bitClip1._x = this.bitClip0._x + this.WIDTH;
      this.bitClip1._y = this.bitClip0._y;
      this.bitClip1.attachBitmap(_loc3_,1,null,true);
      this.onEnterFrame = this.doUpdate;
   }
   function doStop()
   {
      delete this.onEnterFrame;
   }
   function doUpdate()
   {
      var _loc2_ = this.f * (this.mover.vx * this.cos + this.mover.vy * this.sin);
      this.bitClip0._x -= _loc2_;
      this.bitClip1._x -= _loc2_;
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
