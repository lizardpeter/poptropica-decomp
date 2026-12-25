splash._xscale = splash._yscale = 0;
splash._alpha = drop._alpha = 50;
vx = Math.random() * 4 - 2;
vy = Math.random() * 4 - 6;
onEnterFrame = function()
{
   splash._xscale = splash._yscale += 10;
   splash._alpha -= 3;
   if(splash._alpha <= 0)
   {
      delete onEnterFrame;
      this.removeMovieClip();
   }
   vy += 1.5;
   drop._x += vx;
   drop._y += vy;
   if(drop._y > 0)
   {
      drop._visible = false;
   }
};
