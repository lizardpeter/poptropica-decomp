t = 0;
speed = Math.random() * 0.2 + 0.2;
onEnterFrame = function()
{
   t += speed;
   this._xscale = this._yscale = 25 * Math.sin(t) + 75;
};
