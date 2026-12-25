t = 0;
startY = this._y;
speed = 0;
targetSpeed = maxSpeed;
onEnterFrame = function()
{
   t += 0.2;
   if(this._x < leftLimit)
   {
      targetSpeed = maxSpeed;
   }
   else if(this._x > rightLimit)
   {
      targetSpeed = - maxSpeed;
   }
   speed += (targetSpeed - speed) / 20;
   this._x += speed;
   if(speed < 0)
   {
      this._xscale += (-100 - this._xscale) / 4;
      this._y = startY + 6 * Math.cos(t);
      this._rotation = 6 * Math.sin(t);
   }
   else
   {
      this._xscale += (100 - this._xscale) / 4;
      this._y = startY + 6 * Math.sin(t);
      this._rotation = 6 * Math.cos(t);
   }
};
