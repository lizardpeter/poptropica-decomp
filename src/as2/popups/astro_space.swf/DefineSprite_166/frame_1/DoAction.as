function moveShip()
{
   fly();
   var _loc3_ = Math.sqrt(Math.pow(_parent._xmouse - this._x, 2) + Math.pow(_parent._ymouse - this._y, 2));
   if(_loc3_ > stoppedRadius && !_parent.transportRollover)
   {
      _parent.flame();
      speed += (_loc3_ - stoppedRadius) / 100;
      if(speed > maxVelocity)
      {
         speed = maxVelocity;
      }
   }
   else
   {
      speed *= damp;
   }
}
function fly()
{
   goalX = _parent._xmouse;
   goalY = _parent._ymouse;
   targetRad = Math.atan2(goalY - this._y, goalX - this._x);
   targetAngle = targetRad * 180 / 3.141592653589793;
   delX = this._x - goalX;
   delY = this._y - goalY;
   distance = Math.sqrt(delX * delX + delY * delY);
   curAngle = rot;
   delAngle = targetAngle - curAngle;
   if(delAngle < -180)
   {
      delAngle += 360;
   }
   else if(delAngle > 180)
   {
      delAngle -= 360;
   }
   if(distance >= 25)
   {
      if(Math.abs(delAngle) < turn)
      {
         rot = targetAngle;
      }
      else if(delAngle < 0)
      {
         rot -= turn;
      }
      else
      {
         rot += turn;
      }
   }
   rad = rot * 3.141592653589793 / 180;
   prevX = this._x;
   prevY = this._y;
   this._x += speed * Math.cos(rad);
   this._y += speed * Math.sin(rad);
   this._rotation = rot + 90;
}
var swfRoot = _parent._parent._parent;
var destroyed = false;
maxVelocity = 8;
stoppedRadius = 70;
speed = 0;
damp = 0.93;
turn = 10;
accel = 0.2;
rot = 0;
