spread = 360;
count = 0;
max = 30;
onEnterFrame = function()
{
   count++;
   drop = falls.attachMovie("Snow", "drop" + count, count);
   drop._x = Math.random() * spread - spread / 2;
   drop._xscale = drop._yscale = Math.random() * 40 + 60;
   drop.velY = 0;
   drop._alpha = Math.random() * 10 + 10;
   drop.onEnterFrame = function()
   {
      if(this.velY + 1.5 < max)
      {
         this.velY += 1.5;
         this._yscale += 20;
      }
      this._y += this.velY;
      if(this._y >= 875)
      {
         this._alpha = 50;
         this._y = 875;
         this._xscale = this._yscale = 60;
         this.onEnterFrame = function()
         {
            this._xscale = this._yscale += 20;
            this._alpha -= 1;
            if(this._alpha < 0)
            {
               this.removeMovieClip();
            }
         };
      }
   };
};
