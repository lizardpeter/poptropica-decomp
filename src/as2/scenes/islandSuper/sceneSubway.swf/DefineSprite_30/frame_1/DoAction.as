rightLimit = 4560;
downLimit = 600;
speed = 0;
targetSpeed = 0;
wait = 0;
maxWait = 10;
brickCount = 0;
speedStep = 0.25;
onEnterFrame = function()
{
   if(speed < targetSpeed)
   {
      speed += speedStep;
   }
   else if(speed > targetSpeed)
   {
      speed -= speedStep;
   }
   wait++;
   if(wait > maxWait)
   {
      wait = 0;
      if(maxWait == 10)
      {
         maxWait = 20;
      }
      else
      {
         maxWait = 10;
      }
      brickCount++;
      brick = brickRef.duplicateMovieClip("brick" + brickCount, brickCount);
      brick._x = 0;
      brick._y = 0;
      brick.onEnterFrame = function()
      {
         this._x += speed;
         if(this._x > rightLimit)
         {
            this.removeMovieClip();
         }
      };
   }
};
