onEnterFrame = function()
{
   dx = _parent.char._x - this._x;
   dy = _parent.char._y - this._y;
   tilting._rotation = 180 * Math.atan2(dy,- dx) / 3.141592653589793;
};
