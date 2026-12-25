onEnterFrame = function()
{
   spark._xscale = spark._yscale += 30;
   spark._alpha -= 20;
   if(spark._alpha <= 0)
   {
      delete onEnterFrame;
      _root.char.hideBalloon();
   }
};
