startY = this._y;
t = 0;
onEnterFrame = function()
{
   t += 0.03;
   this._y = startY + 50 * Math.sin(t) + 50;
};
