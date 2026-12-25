class Spotlight extends MovieClip
{
   var goalx;
   var onEnterFrame;
   var src;
   var svx;
   var t;
   var track;
   var vx;
   function Spotlight()
   {
      super();
   }
   function init(mySrc, target)
   {
      this.src = mySrc;
      this.track = target;
      this.src._x = this._x;
      this.t = 0;
      this.svx = this.vx = 0;
      this._alpha = this.src._alpha = 0;
   }
   function doStop()
   {
      this.onEnterFrame = this.fadeOut;
   }
   function doStart()
   {
      this.onEnterFrame = this.fadeIn;
   }
   function fadeIn()
   {
      this._alpha = this.src._alpha += 5;
      if(this._alpha >= 100)
      {
         this.onEnterFrame = this.run;
      }
      this.drawLight();
   }
   function fadeOut()
   {
      this._alpha = this.src._alpha -= 6;
      if(this._alpha <= 8)
      {
         delete this.onEnterFrame;
         this._visible = false;
         this.src._visible = false;
      }
      else
      {
         this.drawLight();
      }
   }
   function run()
   {
      this.t += 0.03;
      this.goalx = this.track._x - 500 * Math.sin(this.t);
      var _loc2_ = this.goalx - this._x;
      this.vx += _loc2_ / 100;
      this.svx += (this.track._x - 100 - this.src._x) / 30;
      this.vx *= 0.8;
      this.svx *= 0.8;
      this._xscale = 100 + Math.abs((this._x - this.src._x) / 10);
      this._x += this.vx;
      this.src._x += this.svx;
      this.drawLight();
   }
   function drawLight()
   {
      this.src.clear();
      this.src.lineStyle(0,0,0);
      this.src.beginFill(10605021,30);
      var _loc3_ = this._x - this.src._x;
      var _loc2_ = this._y - this.src._y;
      this.src.moveTo(-8,0);
      this.src.lineTo(_loc3_ - this._width / 2,_loc2_);
      this.src.curveTo(_loc3_ - this._width / 2,_loc2_ + this._height / 2,_loc3_,_loc2_ + this._height / 2);
      this.src.curveTo(_loc3_ + this._width / 2,_loc2_ + this._height / 2,_loc3_ + this._width / 2,_loc2_);
      this.src.lineTo(8,0);
      this.src.endFill();
   }
}
