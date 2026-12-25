this._xscale = this._yscale = Math.random() * 50 + 50;
this._rotation = Math.random() * 360;
this._x = Math.random() * 50 - 25;
this._y = Math.random() * 100 - 20;
speed = (100 - this._xscale) / 5;
onEnterFrame = function()
{
   this._y -= speed;
};
