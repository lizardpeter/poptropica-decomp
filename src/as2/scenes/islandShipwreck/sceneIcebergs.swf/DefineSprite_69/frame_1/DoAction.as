t = Math.random() * 3;
onEnterFrame = function()
{
   t += 0.2;
   this._alpha = 50 * Math.sin(t) + 50;
};
