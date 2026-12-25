baseScale = this._xscale;
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._xscale = baseScale + 4 * Math.sin(t);
};
