podium.vy = -0.6;
podium.base = podium._y;
this.onEnterFrame = function()
{
   podium._y += podium.vy;
   podium.vy += 0.003 * (podium.base - podium._y);
   if(Math.abs(podium.vy) > 0.6)
   {
      podium.vy *= 0.7;
   }
   char._y = podium._y + 67;
};
