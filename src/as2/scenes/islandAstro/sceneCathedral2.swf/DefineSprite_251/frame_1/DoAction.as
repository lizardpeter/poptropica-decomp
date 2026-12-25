t = 0;
bY = this._y;
onEnterFrame = function()
{
   t += 0.15;
   this._y = bY + 2 * Math.sin(t);
};
