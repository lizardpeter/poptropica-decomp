onEnterFrame = function()
{
   dx = _parent.char._x - this._x;
   dy = _parent.char._y - 50 - this._y;
   radians = Math.atan(dy / dx);
   if(dx >= 0)
   {
      radians += 3.141592653589793;
   }
   degrees = 180 * radians / 3.141592653589793;
   pupil._rotation = degrees;
};
