function chooseTarget()
{
   targetX = startX;
   targetY = Math.random() * distance + startY;
   vx = (targetY - this._y) / 40;
}
function drop()
{
   if(_parent.pausedGame == false)
   {
      if(Math.random() * 24 < 1)
      {
         chooseTarget();
      }
      ax = (targetX - this._x) / 24;
      ay = (targetY - this._y) / 24;
      vx += ax;
      vy += ay;
      vx *= damp;
      vy *= damp;
      this._x += vx;
      this._y += vy;
      jointX = startX;
      jointY = (this._y + startY) / 2;
      clear();
      lineStyle(1,15921348,100);
      moveTo(startX - this._x,startY - this._y);
      curveTo(jointX - this._x,jointY - this._y,0,0);
      i = 1;
      while(i <= 8)
      {
         leg = this["leg" + i];
         leg._rotation = leg.startRotation - 12 * (vy / leg._y) * (leg._x / Math.abs(leg._x));
         i++;
      }
   }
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
i = 1;
while(i <= 8)
{
   leg = this["leg" + i];
   leg.startRotation = leg._rotation;
   i++;
}
id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = 0;
hitSpeed = 15;
comicSound = "ouch";
this.onEnterFrame = drop;
