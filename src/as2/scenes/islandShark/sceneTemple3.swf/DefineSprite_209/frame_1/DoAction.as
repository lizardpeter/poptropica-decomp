dustCount = 0;
onEnterFrame = function()
{
   if(Math.random() < 0.5)
   {
      dustCount++;
      dust = container.attachMovie("FairyDust", "dust" + dustCount, dustCount);
      dust._x = Math.random() * 400;
      dust.velX = Math.random() * 10 - 5;
      dust.velY = Math.random() * 3 + 1;
      dust._xscale = dust._yscale = Math.random() * 50 + 50;
      dust._alpha = Math.random() * 25 + 25;
      dust.onEnterFrame = function()
      {
         this._x += this.velX;
         this._y += this.velY;
         if(this._y > 660)
         {
            this.removeMovieClip();
         }
      };
   }
};
