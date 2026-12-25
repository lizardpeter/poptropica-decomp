stop();
ashPile.onEnterFrame = function()
{
   ashPile._xscale -= 10;
   ashPile._yscale -= 10;
   ashPile._alpha -= 10;
   if(ashPile._alpha <= 0)
   {
      delete ashPile.onEnterFrame;
   }
};
