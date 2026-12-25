t = 0;
startY = this._y;
onEnterFrame = function()
{
   t += 1.5;
   this._y = startY + Math.sin(t);
};
