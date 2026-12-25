t = 0;
onEnterFrame = function()
{
   t += 0.5;
   this._alpha = 50 * Math.sin(t) + 50;
};
