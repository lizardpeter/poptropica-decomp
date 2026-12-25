t = 0;
onEnterFrame = function()
{
   t += -0.1;
   i = 1;
   while(i <= 3)
   {
      this["wave" + i]._yscale = 30 * Math.sin(t + i) + 70;
      i++;
   }
};
