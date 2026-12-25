radius = 784;
onEnterFrame = function()
{
   t += 0.03;
   this._rotation = 40 * Math.sin(t);
   gear._rotation = - this._rotation;
   radians = 3.141592653589793 * (this._rotation + 90) / 180;
   sp._x = this._x + radius * Math.cos(radians);
   sp._y = this._y + radius * Math.sin(radians);
   sp.speed = -15 * Math.cos(t);
};
