_root.convertToBitmap(vectorArt, false);
char = _parent._parent.char;
bx = _x;
by = _y;
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   _y = by + 2 * Math.sin(t);
   _xscale = 200 * (_x > char._x) - 100;
};
