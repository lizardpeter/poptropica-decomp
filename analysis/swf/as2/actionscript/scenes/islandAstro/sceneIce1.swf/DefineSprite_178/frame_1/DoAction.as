id = "hit";
funcName = "enemyHit";
hitSpin = -4;
hitVSpeed = -15;
hitSpeed = 15;
comicSound = "chomp";
ground = this._y;
speed = 0.5;
t = 0;
velX = -8;
velY = 0;
accelX = 0;
accelY = 1.5;
damp = 0.85;
jumped = false;
onEnterFrame = function()
{
   t += speed;
   if(!jumping)
   {
      jaw._rotation += (- jaw._rotation) / 4;
      this._rotation = 8 * Math.sin(t);
      tail._rotation = 15 * Math.sin(t - 1.2);
      this._y = ground - 2 * Math.sin(t);
   }
   else
   {
      jaw._rotation = 10 * Math.sin(t) - 10;
      this._rotation = -2 * velY;
      tail._rotation = this._rotation / 2;
      velY += accelY;
      this._y += velY;
      if(this._y > ground && velY > 0)
      {
         jumping = false;
      }
   }
   this._x += velX;
   if(this._x < -50)
   {
      this._x = _parent.rightLimit + 50;
      jumped = false;
   }
   delX = _parent.char._x - this._x;
   if(delX > -160 && delX < 0 && !jumping && !jumped && _parent.char._x > 730 && _parent.char._x < 3250)
   {
      jumped = true;
      jumping = true;
      velY = -30;
   }
};
