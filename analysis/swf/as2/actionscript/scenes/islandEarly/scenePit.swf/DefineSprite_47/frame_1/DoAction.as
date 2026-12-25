spider = _parent._parent;
char = _parent._parent._parent.char;
onEnterFrame = function()
{
   delY = char._y - spider._y;
   delX = char._x - spider._x;
   rad = Math.atan(delY / delX);
   degrees = 180 * rad / 3.141592653589793;
   if(char._x - spider._x >= 0)
   {
      degrees += 180;
   }
   if(spider._xscale < 0)
   {
      degrees = 180 - degrees;
   }
   this._rotation = degrees;
};
