function jump()
{
   this.velX = (2 * Math.round(Math.random()) - 1) * 6;
   this.velY = -8;
}
stop();
velX = 0;
velY = 0;
gravity = 1.5;
ground = this._y;
onEnterFrame = function()
{
   this._y += velY;
   this._x += velX;
   if(this._y < ground)
   {
      gotoAndStop(3);
      velY += gravity;
   }
   else
   {
      gotoAndStop(2);
      velX = 0;
      velY = 0;
      this._y = ground;
   }
   if(velX < 0)
   {
      this._xscale = -100;
   }
   else
   {
      this._xscale = 100;
   }
};
onRollOver = _root.useArrow;
onRelease = function()
{
   jump();
};
