_root.convertToBitmap(spear.vectorArt,true);
char = _parent._parent.char;
bx = _X;
by = _Y;
t = 0;
radius = 5;
onEnterFrame = function()
{
   t += -0.1;
   _X = bx + radius * Math.cos(t);
   _Y = by + radius * Math.sin(t);
   dx = char._x - _X;
   dy = char._y - _Y;
   radians = Math.atan2(dy,dx);
   _rotation = 180 * radians / 3.141592653589793;
};
