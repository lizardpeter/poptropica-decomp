id = "hit";
item = 111;
t = 0;
onEnterFrame = function()
{
   this._rotation += 5;
   t += 0.1;
   this._alpha = this._xscale = this._yscale = 100 * Math.sin(t);
};
