vSpeed = 0;
vAccel = 1;
id = "hit";
funcName = "platformMovingHit";
friction = baseDrag;
speed = 0;
this.onEnterFrame = function()
{
   if(!_parent.pausedGame && !_parent.pausePlatforms)
   {
      if(Math.abs(vSpeed + vAccel) < 5)
      {
         vSpeed += vAccel;
      }
      this._y += vSpeed;
      visClip._y += vSpeed;
      if(this._y > down)
      {
         vAccel = -1;
      }
      else if(this._y < up)
      {
         vAccel = 1;
      }
   }
   if(_parent.pausePlatforms)
   {
      vSpeed = 0;
   }
};
