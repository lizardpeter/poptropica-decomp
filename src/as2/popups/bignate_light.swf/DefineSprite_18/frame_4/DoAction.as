stop();
iWing = 1.5707963267948966;
iJaw = 0;
velX = 0;
velY = 0;
accelX = 0;
accelY = 0;
damp = 0.97;
wait = 0;
onEnterFrame = function()
{
   iWing += 0.5;
   iJaw += 0.3;
   wing._yscale = 100 * Math.cos(iWing);
   jaw._rotation = 30 * Math.sin(iJaw) - 30;
   delX = -1;
   delY = -1;
   rad = Math.atan(delY / delX);
   if(delX >= 0)
   {
      rad += 3.141592653589793;
   }
   accelX = -1 * Math.cos(rad);
   accelY = -1 * Math.sin(rad);
   velX *= damp;
   velY *= damp;
   velX += accelX;
   velY += accelY;
   velX *= damp;
   velY *= damp;
   this._x += velX;
   this._y += velY;
   if(this._y < -400)
   {
      _root.unPauseGame();
      _root.popupClip.removeMovieClip();
   }
};
