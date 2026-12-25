speed = 0;
accel = 1;
id = "hit";
funcName = "platformMovingHit";
friction = baseDrag;
this.onEnterFrame = function()
{
   if(_parent.pausedGame == false)
   {
      if(Math.abs(speed + accel) < 8)
      {
         speed += accel;
      }
      this._x += speed;
      visClip._x += speed;
      visClip2._x += speed;
      visClip3._x += speed;
      visClip3.speed = speed;
      if(waitMax && wait < waitMax && speed == 0)
      {
         wait++;
         accel = 0;
      }
      else if(this._x > right)
      {
         accel = -1;
         wait = 0;
      }
      else if(this._x < left)
      {
         accel = 1;
         wait = 0;
      }
   }
};
