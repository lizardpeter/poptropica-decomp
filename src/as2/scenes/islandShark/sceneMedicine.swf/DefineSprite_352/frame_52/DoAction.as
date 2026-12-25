puffCount = 0;
onEnterFrame = function()
{
   puffCount++;
   puff = smoke.attachMovie("Drip", "puff" + puffCount, puffCount);
   puff.velX = 0;
   puff.velY = 0;
   puff._xscale = puff._yscale = Math.random() * 50 + 150;
   puff._alpha = Math.random() * 25 + 75;
   puff._x = Math.random() * 50 - 25;
   puff.onEnterFrame = function()
   {
      this.velY += -0.2;
      this._x += this.velX;
      this._y += this.velY;
      this._alpha -= 5;
      if(this._alpha <= 0)
      {
         this.removeMovieClip();
      }
   };
};
