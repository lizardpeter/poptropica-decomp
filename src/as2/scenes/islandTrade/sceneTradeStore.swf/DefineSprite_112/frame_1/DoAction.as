onEnterFrame = function()
{
   dx = _parent._xmouse - _x;
   dy = _parent._ymouse - _y;
   radians = Math.atan(dy / dx);
   if(dx >= 0)
   {
      radians += 3.141592653589793;
   }
   degrees = 180 * radians / 3.141592653589793;
   _rotation = degrees;
};
