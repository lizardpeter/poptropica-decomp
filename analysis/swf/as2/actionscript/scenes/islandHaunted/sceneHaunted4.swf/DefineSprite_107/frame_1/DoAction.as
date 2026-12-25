t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._xscale = this._yscale = 100 + 10 * Math.sin(t);
};
