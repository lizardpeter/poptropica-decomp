function drop()
{
   vy = prevY - this._parent._y;
   for(i = 1; i <= 8; i++)
   {
      leg = this["leg" + i];
      leg._rotation = leg.startRotation - 40 * (vy / leg._y) * (leg._x / Math.abs(leg._x));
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
for(i = 1; i <= 8; i++)
{
   leg = this["leg" + i];
   leg.startRotation = leg._rotation;
}
this.onEnterFrame = drop;
