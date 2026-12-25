function fall()
{
   if(this.velY < maxVelY)
   {
      this.velY += gravity;
   }
   t += 0.1308996938995747;
   this._x = startX + 50 * Math.sin(t);
   this._y += this.velY;
   this._rotation = this.startX - this._x;
   if(this._y > ground)
   {
      this.onEnterFrame = wait;
   }
}
function wait()
{
   this._alpha -= 2;
   if(this._alpha <= 0)
   {
      init();
   }
}
function prep()
{
   this._alpha += 2;
   if(this._alpha >= 100)
   {
      this._alpha = 100;
      this.onEnterFrame = fall;
   }
}
function init()
{
   this._x = startX;
   this._y = startY;
   this._rotation = startAngle;
   velY = 0;
   t = 0;
   this.onEnterFrame = prep;
}
gravity = 1;
maxVelY = 4;
startX = this._x;
startY = this._y;
startAngle = this._rotation;
velY = 0;
t = 0;
this.onEnterFrame = fall;
