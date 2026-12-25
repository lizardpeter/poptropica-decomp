bx = _X;
by = _Y;
onEnterFrame = function()
{
   _X = bx + Math.random() - 0.5;
   _Y = by + Math.random() - 0.5;
};
