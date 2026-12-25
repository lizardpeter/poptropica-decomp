stop();
ground = _parent.baseGround;
t = 0;
mag = 0;
t2 = 0;
this.onEnterFrame = function()
{
   movement();
   hitTests();
   if(currentHit == _parent.waterHit)
   {
      t2 += 0.1;
      this._y += 4 * Math.sin(t2) + 4;
   }
   if(Math.random() * 20 < 1)
   {
      eyes.play();
   }
   mag = Math.sqrt(speed * speed + vSpeed * vSpeed) * 2 + 5;
   if(mag > 25)
   {
      mag = 25;
   }
   t += mag / 20;
   tail._rotation = mag * Math.sin(t) + mag;
   if(this._x < 470)
   {
      this._x = 470;
   }
   else if(this._x > 1130)
   {
      this._x = 1130;
   }
};
