t = 0;
onEnterFrame = function()
{
   t += 0.1;
   _xscale = _yscale = 95 + 5 * Math.sin(t);
   _rotation = 2 * Math.sin(t * 3);
};
