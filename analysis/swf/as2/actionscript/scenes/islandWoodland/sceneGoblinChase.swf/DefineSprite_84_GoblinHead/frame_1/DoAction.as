_root.convertToBitmap(vectorArt,false);
char = _parent._parent.char;
bx = _X;
by = _Y;
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   _Y = by + 2 * Math.sin(t);
   _xscale = 200 * (_X > char._x) - 100;
};
