t = Math.random() * 3.141592653589793 * 2;
onEnterFrame = function()
{
   t += 0.2;
   this._xscale = 40 * Math.sin(t) + 60;
};
