t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._alpha = 50 * Math.sin(t) + 50;
};
