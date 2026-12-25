podium.vy = -0.5;
podium.base = podium._y;
this.onEnterFrame = function()
{
   podium._y += podium.vy;
   podium.vy += 0.004 * (podium.base - podium._y);
   if(Math.abs(podium.vy) > 0.5)
   {
      podium.vy *= 0.6;
   }
   char._y = podium._y + 67;
};
