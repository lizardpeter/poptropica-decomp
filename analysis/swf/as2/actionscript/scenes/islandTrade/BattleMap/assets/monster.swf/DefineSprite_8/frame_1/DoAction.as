t = 0;
onEnterFrame = function()
{
   this.t += 0.1;
   this._xscale = this._yscale = 100 + 4 * Math.sin(t);
   this._x = 2 * Math.sin(t);
};
