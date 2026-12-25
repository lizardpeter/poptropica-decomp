onEnterFrame = function()
{
   t += 0.2;
   this._xscale = this._yscale = 30 * Math.sin(t) + 130;
};
