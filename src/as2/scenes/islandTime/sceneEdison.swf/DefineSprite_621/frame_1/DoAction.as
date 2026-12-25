function moveCar()
{
   speed += accel;
   speed *= 0.9;
   this._x += speed;
   _parent.benzHit1.speed = _parent.benzHit2.speed = speed;
   _parent.benzHit1._x += speed;
   _parent.benzHit2._x += speed;
   wheelBack._rotation += speed;
   wheelFront._rotation += speed * 2;
   if(this._x > 2050)
   {
      accel = 0;
      if(speed < 0.5)
      {
         speed = 0;
         _parent.benzHit1.speed = _parent.benzHit2.speed = speed;
         delete onEnterFrame;
      }
   }
   count++;
   smoke = _parent.smokeContainer.attachMovie("Snow", "snow" + count, count);
   smoke._x = this._x - 125;
   smoke._y = this._y - 120;
   smoke._alpha = Math.random() * 10 + 20;
   smoke._rotation = Math.random() * 360;
   smoke._xscale = smoke._yscale = Math.random() * 100 + 300;
   smoke.velX = Math.random() * 4 - 8;
   smoke.velY = Math.random() * 2 - 1;
   smoke.onEnterFrame = function()
   {
      this.velY += -0.5;
      this.velX *= damp;
      this.velY *= damp;
      this._x += this.velX;
      this._y += this.velY;
      this._alpha -= 0.5;
      if(this._alpha < 0)
      {
         this.removeMovieClip();
      }
   };
   motor.play();
}
speed = 0;
accel = 0;
count = 7000;
damp = 0.95;
motorGlow._visible = false;
hit.onRollOver = function()
{
   _root.useArrow();
   motorGlow._visible = true;
};
hit.onRollOut = function()
{
   motorGlow._visible = false;
};
hit.onPress = function()
{
   onEnterFrame = moveCar;
   accel = 0.8;
   delete this.onRollOver;
   delete this.onPress;
   delete this.onRollOut;
   motorGlow._visible = false;
};
