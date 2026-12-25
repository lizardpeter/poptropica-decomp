t = 0;
onEnterFrame = function()
{
   t += 0.3;
   _alpha = 50 * Math.sin(t) + 50;
};
