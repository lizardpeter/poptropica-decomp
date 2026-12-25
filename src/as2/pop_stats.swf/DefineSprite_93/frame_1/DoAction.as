onEnterFrame = function()
{
   dx = _parent._xmouse - this._x;
   dy = _parent._ymouse - this._y;
   radians = Math.atan2(dy, dx);
   this._rotation = 180 * radians / 3.141592653589793;
};
