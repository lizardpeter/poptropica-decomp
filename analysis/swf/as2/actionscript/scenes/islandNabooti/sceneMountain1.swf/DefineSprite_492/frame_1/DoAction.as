function movement()
{
   delX = _parent.char._x - this._x;
   this._y = currentHit._y + (this._x - currentHit._x) * Math.tan(radians);
   this._rotation = dir * currentHit._rotation;
   vSpeed = 0;
   if(!hitting)
   {
      if(delX > 50 && _parent.char.currentHit == currentHit)
      {
         dir = -1;
         speed += (maxSpeed - speed) / 8;
         if(!charging)
         {
            charging = true;
            avatar.gotoAndPlay("walk");
         }
      }
      else if(delX < -50 && _parent.char.currentHit == currentHit)
      {
         dir = 1;
         speed += (- maxSpeed - speed) / 8;
         if(!charging)
         {
            charging = true;
            avatar.gotoAndPlay("walk");
         }
      }
      else
      {
         speed += (- speed) / 8;
         charging = false;
         avatar.gotoAndStop("stand");
      }
   }
   this._x += speed;
   if(this._x > rightLimit)
   {
      this._x = rightLimit;
   }
   else if(this._x < leftLimit)
   {
      this._x = leftLimit;
   }
   this._xscale = dir * charScale;
}
function chooseTarget()
{
   hitting = true;
   avatar.gotoAndPlay("charge");
}
id = "hit";
funcName = "enemyHit";
hitSpin = -4;
hitVSpeed = -32;
hitSpeed = 5;
comicSound = "whack";
speed = 0;
maxSpeed = 12;
gravity = 1.5;
isObject = true;
var coordinates = new Object();
ht = 80;
dir = 1;
charging = false;
charScale = this._xscale;
hitting = false;
radians = currentHit._rotation * 3.141592653589793 / 180;
onEnterFrame = movement;
