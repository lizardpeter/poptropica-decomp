t = 0;
onEnterFrame = function()
{
   t += -0.3;
   this._xscale = 100 + 5 * Math.sin(t);
   this._yscale = 100 + 5 * Math.cos(t);
};
