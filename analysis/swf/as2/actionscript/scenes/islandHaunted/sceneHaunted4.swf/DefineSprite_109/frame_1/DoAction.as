t = Math.random() * 6;
by = _Y;
_rotation = Math.random() * 360;
onEnterFrame = function()
{
   _rotation = _rotation + 2;
   t += 0.1;
   _Y = by + 2 * Math.sin(t);
};
