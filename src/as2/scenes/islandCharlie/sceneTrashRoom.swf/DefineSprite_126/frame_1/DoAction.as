char = _parent._parent.char;
onEnterFrame = function()
{
   dx = char._x - _parent.finalX;
   dy = char._y - _parent.finalY;
   radians = Math.atan2(dy, dx);
   _rotation = 180 * radians / 3.141592653589793 - _parent._rotation;
};
