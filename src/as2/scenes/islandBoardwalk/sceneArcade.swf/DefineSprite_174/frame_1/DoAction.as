by = _y;
t = 0;
onEnterFrame = function()
{
   t += 0.05;
   _y = by + 2 * Math.sin(t);
};
