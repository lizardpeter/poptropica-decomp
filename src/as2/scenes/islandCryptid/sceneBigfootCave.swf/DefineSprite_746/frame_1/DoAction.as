onEnterFrame = function()
{
   dx = this._x - _parent._xmouse;
   dy = this._y - _parent._ymouse;
   radians = Math.atan2(dy, dx);
   _rotation = 180 * radians / 3.141592653589793;
};
