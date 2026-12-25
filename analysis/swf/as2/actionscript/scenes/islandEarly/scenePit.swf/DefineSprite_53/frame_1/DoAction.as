function halt()
{
   i = 1;
   while(i <= 4)
   {
      legsFront["leg" + i].stop();
      legsBack["leg" + i].stop();
      i++;
   }
}
function walk()
{
   i = 1;
   while(i <= 4)
   {
      legsFront["leg" + i].gotoAndPlay(i * 2);
      legsBack["leg" + i].gotoAndPlay(i * 2 + 2);
      i++;
   }
}
function chooseTarget()
{
   targetX = Math.random() * (_parent.bg._width - 300) + 200;
}
id = "hit";
funcName = "enemyHit";
hitSpin = -4;
hitVSpeed = -20;
hitSpeed = 15;
speed = 0;
accel = 0;
walking = false;
xScale = this._xscale;
targetX = this._x;
i = 0;
headY = head._y;
this.onEnterFrame = function()
{
   if(_parent.pausedGame == false)
   {
      if(Math.random() * 48 < 1)
      {
         if(Math.random() < 0.5 && _parent.char._x > 100)
         {
            targetX = _parent.char._x;
         }
         else
         {
            chooseTarget();
         }
      }
      if(targetX - this._x > 40)
      {
         accel = 4;
      }
      else if(targetX - this._x < -40)
      {
         accel = -4;
      }
      else
      {
         accel = 0;
         speed *= 0.5;
      }
      if(Math.abs(speed + accel) <= 12)
      {
         speed += accel;
      }
      if(speed > 0)
      {
         this._xscale = - xScale;
      }
      else if(speed < 0)
      {
         this._xscale = xScale;
      }
      this._x += speed;
      if(Math.abs(speed) > 1)
      {
         if(walking == false)
         {
            walk();
         }
         walking = true;
         i += 0.5;
         head._rotation = 2 * Math.sin(i);
         head._y = headY - 2 * Math.sin(i);
      }
      else
      {
         walking = false;
         halt();
      }
   }
};
