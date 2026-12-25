t = 0;
onEnterFrame = function()
{
   t += 0.4;
   this._yscale = 100 * Math.cos(t);
   this._rotation = this._yscale / 4;
   _parent._y += this._rotation / 10;
};
