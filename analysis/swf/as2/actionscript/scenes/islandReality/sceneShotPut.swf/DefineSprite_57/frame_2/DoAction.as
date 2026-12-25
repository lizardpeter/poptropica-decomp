t = 0;
bar._yscale = 10;
onEnterFrame = function()
{
   t += 0.2;
   bar._yscale = 55 + 45 * Math.sin(t);
};
