onEnterFrame = function()
{
   delX = _parent.char._x - this._x;
   delY = _parent.char._y - this._y;
   rad = Math.atan(delY / delX);
   if(delX >= 0)
   {
      rad += 3.141592653589793;
   }
   degrees = 180 * rad / 3.141592653589793;
   pupil._rotation = degrees;
};
