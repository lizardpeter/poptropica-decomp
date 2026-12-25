by = _Y;
t = 0;
onEnterFrame = function()
{
   t += 0.05;
   _Y = by + 2 * Math.sin(t);
};
