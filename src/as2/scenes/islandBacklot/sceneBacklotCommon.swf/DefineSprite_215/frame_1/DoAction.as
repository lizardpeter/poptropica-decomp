onEnterFrame = function()
{
   radians = Math.atan2(_parent._ymouse - _y, _parent._xmouse - _x);
   _rotation = 180 * radians / 3.141592653589793;
};
