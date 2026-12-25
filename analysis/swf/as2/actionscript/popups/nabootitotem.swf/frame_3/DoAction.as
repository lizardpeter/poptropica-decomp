takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
planet.onEnterFrame = function()
{
   this._rotation += 0.1;
};
small._xscale = small._yscale = 0;
small.velX = 0;
small.velY = 0;
small.wait = 0;
small.onEnterFrame = function()
{
   this.wait = this.wait + 1;
   if(this.wait > 30)
   {
      this._x += this.velX;
      this._y += this.velY;
      this.velX += 0.05;
      this.velY -= 0.05;
      this._xscale = this._yscale += this.velX / 2;
      if(this._x > 1000)
      {
         _root.camera.scene.winGame();
         _root.unPauseGame();
         _root.popupClip.removeMovieClip();
      }
      this._rotation += 0.05;
   }
};
createEmptyMovieClip("sparks",getNextHighestDepth());
sparks.onEnterFrame = function()
{
   spark = attachMovie("Spark","spark" + getNextHighestDepth(),getNextHighestDepth());
   spark._x = small._x;
   spark._y = small._y;
   spark.velX = Math.random() * 4 - 2;
   spark.velY = Math.random() * 4 - 2;
   spark._xscale = spark._yscale = small._xscale / 2 + Math.random() * 20 + 10;
   spark.onEnterFrame = function()
   {
      this.velX *= 0.95;
      this.velY *= 0.95;
      this._x += this.velX;
      this._y += this.velY;
      this._alpha -= 5;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
};
