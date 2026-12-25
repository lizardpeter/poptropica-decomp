t = 0;
by = this._y;
onEnterFrame = function()
{
   t += 0.1;
   this._y = by + 5 * Math.sin(t);
   this._rotation = 4 * Math.sin(t * 2);
};
