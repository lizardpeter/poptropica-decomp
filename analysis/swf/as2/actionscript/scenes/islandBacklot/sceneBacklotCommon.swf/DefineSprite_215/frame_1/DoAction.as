onEnterFrame = function()
{
   radians = Math.atan2(_parent._ymouse - _Y,_parent._xmouse - _X);
   _rotation = 180 * radians / 3.141592653589793;
};
