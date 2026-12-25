t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._alpha = 20 * Math.sin(t) + 70;
};
