stop();
count = 0;
onEnterFrame = function()
{
   if(Math.random() < 0.1)
   {
      count++;
      bubble = attachMovie("Bubble", "bubble" + count, count);
      bubble._x = Math.random() * 200 - 100;
      bubble._y = 100;
      bubble._xscale = bubble._yscale = Math.random() * 75 + 25;
      bubble.velY = 0;
      bubble.onEnterFrame = function()
      {
         if(this._y > 35)
         {
            this.velY += -0.5;
         }
         else
         {
            this.velY *= 0.8;
            if(Math.abs(this.velY) < 0.1)
            {
               this.removeMovieClip();
            }
         }
         this._y += this.velY;
      };
   }
   if(Math.random() < 0.05)
   {
      count++;
      z = attachMovie("Z", "z" + count, count);
      z._x = Math.random() * 20 - 10;
      z._y = 100;
      z.velX = 0;
      z.velY = -5;
      z.onEnterFrame = function()
      {
         this.velX += -0.02;
         this._x += this.velX;
         this._y += this.velY;
         this._alpha -= 1;
         if(this._alpha <= 0)
         {
            this.removeMovieClip();
         }
      };
   }
};
