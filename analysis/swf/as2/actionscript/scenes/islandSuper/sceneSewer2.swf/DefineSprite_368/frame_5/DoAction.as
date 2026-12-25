stop();
speed = baseSpeed;
curSpeed = 0;
limit = this._x + span;
startX = this._x;
prevSpeed = curSpeed;
t = 0;
startY = this._y;
charScale = this._xscale;
onEnterFrame = function()
{
   if(_parent.posedBoss)
   {
      prevSpeed = curSpeed;
      curSpeed += (speed - curSpeed) / 4;
      this._x += curSpeed;
      if(this._x > limit)
      {
         speed = - baseSpeed;
      }
      else if(this._x < startX)
      {
         speed = baseSpeed;
      }
      this._xscale = charScale * Math.abs(curSpeed) / curSpeed;
      if(prevSpeed < 0 && curSpeed > 0 || prevSpeed > 0 && curSpeed < 0)
      {
         tail._xscale = 0;
      }
      tail._xscale += (100 - tail._xscale) / 4;
      t += 0.7;
      this._y = startY + 2 * Math.sin(t);
   }
};
