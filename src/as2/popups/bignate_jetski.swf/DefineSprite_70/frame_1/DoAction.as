startY = this._y;
t = 0;
onEnterFrame = function()
{
   t += 0.2;
   this._y = startY + 2 * Math.sin(t);
};
