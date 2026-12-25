onEnterFrame = function()
{
   dx = _parent._xmouse - _X;
   dy = _parent._ymouse - _Y;
   radians = Math.atan(dy / dx);
   if(dx >= 0)
   {
      radians += 3.141592653589793;
   }
   degrees = 180 * radians / 3.141592653589793;
   _rotation = degrees;
};
