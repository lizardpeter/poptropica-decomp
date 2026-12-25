bx = _x;
by = _y;
onEnterFrame = function()
{
   _x = bx + Math.random() - 0.5;
   _y = by + Math.random() - 0.5;
};
