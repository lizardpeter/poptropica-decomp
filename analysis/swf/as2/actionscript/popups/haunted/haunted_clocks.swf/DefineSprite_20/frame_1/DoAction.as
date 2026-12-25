function moveHands()
{
   hand1._rotation += speed;
   hand2._rotation += speed / 12;
   clockGlow._alpha = speed * 7;
}
function showSkull()
{
   wait = 0;
   springing = true;
   vx = Math.random() * 16 - 8;
   vy = Math.random() * 8 - 4;
   skull.onEnterFrame = function()
   {
      dx = bx - this._x;
      dy = by - this._y;
      ax = dx / 20;
      ay = dy / 20;
      vx += ax;
      vy += ay;
      vx *= damp;
      vy *= damp;
      this._x += vx;
      this._y += vy;
      this._rotation = (- dx) * 2;
      spring._height = -50 - skull._y;
      spring._x = this._x;
      spring._y = this._y;
      wait++;
      if(wait > 90)
      {
         hideSkull();
      }
   };
}
function hideSkull()
{
   springing = false;
   skull.onEnterFrame = function()
   {
      vy += 1;
      this._x += (- this._x) / 4;
      this._y += vy;
      this._rotation += (- this._rotation) / 4;
      spring._height = -50 - skull._y;
      spring._x = this._x;
      spring._y = this._y;
      if(this._y > 15)
      {
         delete this.onEnterFrame;
      }
   };
}
speed = 0;
bx = skull._x;
by = skull._y;
skull._y = 15;
spring._height = 0;
spring._y = 15;
damp = 0.95;
