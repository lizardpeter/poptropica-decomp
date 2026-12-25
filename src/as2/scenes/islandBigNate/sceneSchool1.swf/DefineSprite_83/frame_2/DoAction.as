stop();
id = "hit";
funcName = "enemyHit";
hitSpin = -4;
hitVSpeed = -10;
hitSpeed = 15;
comicSound = "ouch";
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
   wait++;
   if(_parent.char._y > 890)
   {
      delX = startX - this._x;
      delY = startY - this._y;
      if(Math.abs(delX) < 10 && Math.abs(delY) < 10)
      {
         this._x = startX;
         this._y = startY;
         play();
      }
   }
   else if(wait > 10)
   {
      delX = _parent.char._x - this._x;
      delY = _parent.char._y - 50 - this._y;
   }
   else
   {
      delX = -10;
      delY = -1;
   }
   rad = Math.atan(delY / delX);
   if(delX >= 0)
   {
      rad += 3.141592653589793;
   }
   accelX = -2 * Math.cos(rad);
   accelY = -2 * Math.sin(rad);
   velX *= damp;
   velY *= damp;
   velX += accelX;
   velY += accelY;
   velX *= damp;
   velY *= damp;
   this._x += velX;
   this._y += velY;
   if(velX > 0)
   {
      this._xscale = -100;
   }
   else
   {
      this._xscale = 100;
   }
};
