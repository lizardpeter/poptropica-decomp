t = 0;
onEnterFrame = function()
{
   t += 0.07;
   fish1._x = 25 * Math.sin(t);
   fish2._x = 25 * Math.sin(t + 1);
   fish1._xscale = 100 * Math.cos(t);
   fish2._xscale = -100 * Math.cos(t + 1);
   fish1._rotation = 10 * Math.sin(t * 4);
   fish2._rotation = 10 * Math.sin(t * 4);
};
