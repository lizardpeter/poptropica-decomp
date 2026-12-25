function pickTarget()
{
   i++;
   goalX = startX + Math.random() * 200 - 100;
   goalY = startY + Math.random() * 200 - 100;
   turn = Math.random() * 8 + 8;
   targetSpeed = Math.random() * 5 + 3;
}
function fly()
{
   speed += (targetSpeed - speed) / 12;
   targetRad = Math.atan2(goalY - this._y, goalX - this._x);
   targetAngle = targetRad * 180 / 3.141592653589793;
   delX = this._x - goalX;
   delY = this._y - goalY;
   distance = Math.sqrt(delX * delX + delY * delY);
   curAngle = rotation;
   this._rotation = rotation;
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
}
stop();
rotation = Math.random() * 360;
speed = Math.random() * 5 + 3;
targetSpeed = Math.random() * 9 + 1;
targetAngle = 0;
startX = this._x;
startY = this._y;
pickTarget();
onEnterFrame = fly;
this.onRollOver = _root.useArrow;
this.onPress = function()
{
   delete this.onEnterFrame;
   nextFrame();
   delete this.onRollOver;
   delete this.onPress;
};
