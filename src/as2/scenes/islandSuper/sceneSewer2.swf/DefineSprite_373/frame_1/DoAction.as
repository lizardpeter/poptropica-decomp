function pickTarget()
{
   goalX = baseX + Math.random() * 100 - 50;
   goalY = baseY + Math.random() * 100 - 50;
   turn = Math.random() * 8 + 12;
   targetSpeed = Math.random() * 5 + 10;
}
function fly()
{
   if(_parent.noSting)
   {
      this.id = null;
   }
   speed += (targetSpeed - speed) / 12;
   targetRad = Math.atan2(goalY - this._y, goalX - this._x);
   targetAngle = targetRad * 180 / 3.141592653589793;
   delX = this._x - goalX;
   delY = this._y - goalY;
   distance = Math.sqrt(delX * delX + delY * delY);
   curAngle = rotation;
   delAngle = targetAngle - curAngle;
   if(delAngle < -180)
   {
      delAngle += 360;
   }
   else if(delAngle > 180)
   {
      delAngle -= 360;
   }
   if(distance >= 50)
   {
      if(Math.abs(delAngle) < turn)
      {
         rotation = targetAngle;
      }
      else if(delAngle < 0)
      {
         rotation -= turn;
      }
      else
      {
         rotation += turn;
      }
   }
   else
   {
      pickTarget();
   }
   rad = rotation * 3.141592653589793 / 180;
   this._x += speed * Math.cos(rad);
   this._y += speed * Math.sin(rad);
   wait++;
   if(wait > 62)
   {
      wait = 0;
      baseX = _parent.flyTarget._x;
      baseY = _parent.flyTarget._y - 50;
      pickTarget();
   }
}
id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -10;
hitSpeed = 15;
comicSound = "sting";
rotation = Math.random() * 360;
speed = Math.random() * 5 + 3;
targetSpeed = Math.random() * 5 + 5;
targetAngle = 0;
wait = 0;
baseX = this._x;
baseY = this._y;
pickTarget();
onEnterFrame = fly;
