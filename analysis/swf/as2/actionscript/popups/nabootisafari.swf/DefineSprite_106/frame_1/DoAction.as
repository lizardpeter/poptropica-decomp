stop();
targetAngle = 0;
hit1.startY = hit1._y;
startY = this._y;
flying = false;
gravity = 1;
velY = 0;
targetY = -600;
onEnterFrame = function()
{
   if(flying)
   {
      gravity = -0.3;
      targetAngle = 45;
      if(this._y < targetY)
      {
         flying = false;
      }
   }
   else
   {
      gravity = 1;
      if(Math.random() * 30 < 1)
      {
         targetAngle = Math.random() * 100;
      }
   }
   if(velY < 6)
   {
      velY += gravity;
   }
   this._y += velY;
   if(this._y >= startY)
   {
      this._y = startY;
      velY = 0;
      gotoAndStop(2);
      if(Math.random() * 60 < 1)
      {
         targetY = (- Math.random()) * 1000 - 300;
         flying = true;
      }
   }
   else
   {
      gotoAndStop(3);
   }
   head._rotation += (targetAngle - head._rotation) / 4;
   hit1._y += (hit1.startY + 0.8 * targetAngle - hit1._y) / 4;
};
