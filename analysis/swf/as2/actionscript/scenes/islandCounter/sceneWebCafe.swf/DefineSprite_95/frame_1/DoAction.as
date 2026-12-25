t = 0;
onEnterFrame = function()
{
   t += 0.2;
   this._alpha = 50 + 50 * Math.sin(t);
};
