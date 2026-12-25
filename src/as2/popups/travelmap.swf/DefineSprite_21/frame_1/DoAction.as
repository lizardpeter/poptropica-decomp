t = 0;
onEnterFrame = function()
{
   t += -0.1;
   for(i = 1; i <= 3; i++)
   {
      this["wave" + i]._yscale = 30 * Math.sin(t + i) + 70;
   }
};
