baseY = this._y;
t = 0;
onEnterFrame = function()
{
   t += 0.1;
   this._y = baseY + 3 * Math.sin(t);
};
