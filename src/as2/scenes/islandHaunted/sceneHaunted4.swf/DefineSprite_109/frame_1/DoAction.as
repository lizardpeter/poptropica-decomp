t = Math.random() * 6;
by = _y;
_rotation = Math.random() * 360;
onEnterFrame = function()
{
   _rotation += 2;
   t += 0.1;
   _y = by + 2 * Math.sin(t);
};
