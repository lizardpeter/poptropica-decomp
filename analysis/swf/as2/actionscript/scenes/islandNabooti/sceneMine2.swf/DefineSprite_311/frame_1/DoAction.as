function movement()
{
   i = 0;
   while(i <= 6)
   {
      p = _parent["p" + i];
      if(p.hitTest(coordinates.x,coordinates.y,true))
      {
         currentHit = p;
      }
      else if(currentHit == p)
      {
         currentHit = null;
      }
      i++;
   }
   if(currentHit != null)
   {
      this._y = currentHit._y + (this._x - currentHit._x) * Math.tan(currentHit._rotation * 3.141592653589793 / 180);
      this._rotation += (currentHit._rotation - this._rotation) / 6;
      vSpeed = 0;
      speed += this._rotation / 10;
      if(speed > 10)
      {
         speed = 10;
      }
      else if(speed < -10)
      {
         speed = -10;
      }
   }
   else if(vSpeed + gravity < 30)
   {
      vSpeed += gravity;
   }
   this._x += speed;
   this._y += vSpeed;
   if(this.hit.hitTest(_parent.cartBounce))
   {
      this.speed *= -1;
   }
   wheel1._rotation = wheel2._rotation += speed * 2;
   mp.speed = speed;
   mp._x = this._x + ht * Math.sin(this._rotation * 3.141592653589793 / 180);
   mp._y = this._y - ht * Math.cos(this._rotation * 3.141592653589793 / 180);
   mp._rotation = this._rotation;
   if(this._x > 2400)
   {
      if(_parent.char.currentHit == mp)
      {
         _parent.char.currentHit = null;
         _parent.char.ground = _parent.baseGround;
      }
      mp.removeMovieClip();
      id = null;
      onEnterFrame = function()
      {
         this._x += speed;
         if(this._x > 2600)
         {
            cartMask.removeMovieClip();
            this.removeMovieClip();
         }
      };
   }
}
funcName = "enemyHit";
hitSpin = -4;
hitVSpeed = -15;
hitSpeed = 20;
comicSound = "whack";
currentHit = _parent.p0;
speed = 0;
vSpeed = 0;
gravity = 1.5;
isObject = true;
var coordinates = new Object();
ht = 140;
