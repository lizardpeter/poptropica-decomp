id = "hit";
item = 92;
funcName = "itemHit";
t = 0;
startX = this._x;
startY = this._y;
baseY = startY;
radians = 0;
r = 100;
onEnterFrame = function()
{
   t += 0.03;
   baseY = startY + 300 * Math.sin(t);
   radians -= 0.1;
   this._x = startX + r * Math.cos(radians);
   this._y = baseY + r * Math.sin(radians);
   this._rotation = 180 * radians / 3.141592653589793;
};
