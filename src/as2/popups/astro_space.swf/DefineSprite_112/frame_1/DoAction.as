count = 0;
r = 350;
starColors = [4294967295.0, 4291213787.0, 4289385194.0, 4294175136.0];
onEnterFrame = function()
{
   starColor = starColors[Math.floor(Math.random() * starColors.length)];
   var _loc2_ = new flash.display.BitmapData(2, 2, false, starColor);
   count++;
   star = createEmptyMovieClip("star" + count, count);
   star.attachBitmap(_loc2_, star.getNextHighestDepth());
   star.radians = Math.random() * 2 * 3.141592653589793;
   star.r = Math.random() * r;
   star._x = star.r * Math.cos(star.radians);
   star._y = star.r * Math.sin(star.radians);
   star.vx = Math.random() * 4 - 2;
   star.vy = Math.random() * 4 - 2;
   star.velocity = (r - star.r) / (r * 10);
   star._alpha = 0;
   star._xscale = star._yscale = Math.random() * 50 + 100;
   star.onEnterFrame = function()
   {
      if(this._alpha < 100)
      {
         this._alpha += 2;
      }
      this.velocity += 0.001;
      this.radians -= this.velocity;
      this.r -= 80 * this.velocity;
      this._x = this.r * Math.cos(this.radians);
      this._y = this.r * Math.sin(this.radians);
      if(this.r <= 0)
      {
         this.removeMovieClip();
      }
      this.clear();
      this.lineStyle(1, 16777215, 25);
      this.moveTo(0, 0);
      this.curveTo(Math.random() * 50 - 25, Math.random() * 50 - 25, Math.random() * 100 - 50, Math.random() * 100 - 50);
   };
   swirl._rotation += 4;
};
