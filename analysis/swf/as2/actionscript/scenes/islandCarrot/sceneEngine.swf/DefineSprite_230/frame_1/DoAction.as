speed = 0;
accel = 1;
id = "hit";
funcName = "platformMovingHit";
friction = baseDrag;
this.onEnterFrame = function()
{
   if(!_parent.pausedGame && !_parent.pausePlatforms)
   {
      if(Math.abs(speed + accel) < 8)
      {
         speed += accel;
      }
      this._x += speed;
      visClip._x += speed;
      if(this._x > right)
      {
         accel = -1;
      }
      else if(this._x < left)
      {
         accel = 1;
      }
   }
   if(_parent.pausePlatforms)
   {
      speed = 0;
   }
   extra.speed = speed;
   extra._x += speed;
};
