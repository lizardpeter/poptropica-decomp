smokeCount = 10000;
smokeWait = 0;
dSmoke.onEnterFrame = function()
{
   smokeWait++;
   if(smokeWait > 80)
   {
      smokeWait = 0;
   }
   else if(smokeWait > 60)
   {
      smokeCount++;
      smoke = this.duplicateMovieClip("smoke" + smokeCount, smokeCount);
      smoke._alpha = 100;
      smoke._x += Math.random() * 2 - 1;
      smoke._y += Math.random() * 2 - 1;
      smoke.velX = Math.random() * 0.4 - 0.2;
      smoke.velY = Math.random() * 1 - 0.5;
      smoke._xscale = smoke._yscale = Math.random() * 50 + 50;
      smoke.onEnterFrame = function()
      {
         if(this.velY > -1)
         {
            this.velY += -0.05;
         }
         else
         {
            this.velX += -0.05;
         }
         this._x += this.velX;
         this._y += this.velY;
      };
   }
};
