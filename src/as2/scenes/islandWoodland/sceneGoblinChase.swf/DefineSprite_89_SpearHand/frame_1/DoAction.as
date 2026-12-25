_root.convertToBitmap(spear.vectorArt, true);
char = _parent._parent.char;
bx = _x;
by = _y;
t = 0;
radius = 5;
onEnterFrame = function()
{
   t += -0.1;
   _x = bx + radius * Math.cos(t);
   _y = by + radius * Math.sin(t);
   dx = char._x - _x;
   dy = char._y - _y;
   radians = Math.atan2(dy, dx);
   _rotation = 180 * radians / 3.141592653589793;
};
