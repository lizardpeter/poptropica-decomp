class Furnace extends MovieClip
{
   var onEnterFrame;
   var speed;
   var t;
   function Furnace()
   {
      super();
      this.t = 0;
      this.speed = 0.3;
   }
   function init(fire)
   {
      var _loc3_ = new flash.display.BitmapData(fire._width,fire._height,true,0);
      _loc3_.draw(fire);
      this.attachBitmap(_loc3_,1,null,true);
      this.swapDepths(fire);
      this._x = fire._x;
      this._y = fire._y;
      this._alpha = 80;
      fire.removeMovieClip();
      this.onEnterFrame = this.doUpdate;
   }
   function doUpdate()
   {
      this.t += this.speed;
      this._alpha = 80 + 20 * Math.sin(this.t);
      if(Math.random() < 0.2)
      {
         this.speed = Math.random() * 0.7 + 0.1;
      }
   }
   function turnOff()
   {
      this.onEnterFrame = this.fade;
   }
   function fade()
   {
      this.t += 0.1;
      this._alpha = this._alpha - 2 + 20 * Math.sin(this.t);
      if(this._alpha <= 0)
      {
         this._visible = false;
         delete this.onEnterFrame;
      }
   }
}
