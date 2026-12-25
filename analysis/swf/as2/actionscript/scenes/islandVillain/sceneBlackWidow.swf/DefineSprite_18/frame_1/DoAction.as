function drop()
{
   vy = prevY - this._parent._y;
   i = 1;
   while(i <= 8)
   {
      leg = this["leg" + i];
      leg._rotation = leg.startRotation - 40 * (vy / leg._y) * (leg._x / Math.abs(leg._x));
      i++;
   }
   prevY = this._parent._y;
}
vx = 0;
vy = 0;
ax = 0;
ay = 0;
damp = 0.8;
startX = this._x;
startY = this._y;
targetX = startX;
targetY = startY;
jointX = startX;
jointY = startY;
var prevY = 0;
i = 1;
while(i <= 8)
{
   leg = this["leg" + i];
   leg.startRotation = leg._rotation;
   i++;
}
this.onEnterFrame = drop;
