function startSmoke()
{
   onEnterFrame = function()
   {
      if(Math.random() < 0.5)
      {
         smoke = Smoke.duplicateMovieClip("smoke" + getNextHighestDepth(), getNextHighestDepth());
         smoke._x += Math.random() * 4 - 2;
         smoke._xscale = smoke._yscale = Math.random() * 50 + 100;
         smoke._rotation = Math.random() * 360;
         smoke.velX = 0;
         smoke.velY = 0;
         smoke._alpha = Math.random() * 40 + 5;
         smoke.onEnterFrame = function()
         {
            this.velX += 0.03;
            if(this.velY > -2)
            {
               this.velY += -0.5;
            }
            this._x += this.velX;
            this._y += this.velY;
            this._xscale = this._yscale += 10;
            this._alpha -= 0.5;
            if(this._alpha <= 0)
            {
               this.removeMovieClip();
            }
         };
      }
   };
}
stop();
