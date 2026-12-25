onEnterFrame = function()
{
   dx = _parent._xmouse - _x;
   dy = _parent._ymouse - _y;
   radians = Math.atan2(dy, dx);
   _rotation = 180 * radians / 3.141592653589793;
};
