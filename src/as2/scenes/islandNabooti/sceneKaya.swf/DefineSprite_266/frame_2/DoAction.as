t = 0;
sX = cheek._x;
sY = cheek._y;
onEnterFrame = function()
{
   t += 0.15;
   this._rotation = -15 + 5 * Math.sin(t);
   cheek._x = sX + 2 * Math.cos(t);
   cheek._y = sY + 2 * Math.sin(t);
};
