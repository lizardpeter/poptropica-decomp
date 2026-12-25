id = "hit";
funcName = "platformMovingHit";
friction = baseDrag;
lastX = this._x;
swingAccel = 0;
swingSpeed = 0;
this.onEnterFrame = function()
{
   if(_parent.pausedGame == false)
   {
      if(swingClip._rotation < 0)
      {
         swingAccel = 0.1;
      }
      else
      {
         swingAccel = -0.1;
      }
      swingSpeed += swingAccel;
      swingClip._rotation += swingSpeed;
      lastX = this._x;
      radians = swingClip._rotation * 3.141592653589793 / 180;
      this._x = swingClip._x - length * Math.sin(radians);
      this._y = swingClip._y + length * Math.cos(radians);
      visClip._x = this._x;
      visClip._y = this._y - 5;
      visClip._rotation = swingClip._rotation;
      speed = this._x - lastX;
   }
};
