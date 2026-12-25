t = 0;
onEnterFrame = function()
{
   t += 0.5;
   this._rotation = 10 * Math.sin(t) + 10;
};
