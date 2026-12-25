onEnterFrame = function()
{
   dx = _xmouse;
   dy = _ymouse;
   radians = Math.atan(dy / dx);
   if(dx >= 0)
   {
      radians += 3.141592653589793;
   }
   degrees = 180 * radians / 3.141592653589793;
   pupil._rotation = degrees;
};
