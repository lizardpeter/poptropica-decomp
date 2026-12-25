t = 0;
startY = this._y;
onEnterFrame = function()
{
   t += 0.1;
   this._y = _parent.mp._y = startY + 10 * Math.sin(t);
};
