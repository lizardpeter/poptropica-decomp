by = _y;
t = 1;
onEnterFrame = function()
{
   t += 0.05;
   _y = by + 2 * Math.sin(t);
};
