t = 0;
onEnterFrame = function()
{
   this._rotation += 5;
   t += 0.1;
   this._alpha = 300 * Math.sin(t) - 200;
};
