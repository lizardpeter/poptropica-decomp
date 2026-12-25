bY = this._y;
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._y = bY + 6 * Math.sin(t);
};
