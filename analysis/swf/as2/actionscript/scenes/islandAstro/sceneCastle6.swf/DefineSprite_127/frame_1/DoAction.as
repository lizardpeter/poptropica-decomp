charScale = this._xscale;
speed = 0;
by = this._y;
t = 0;
onEnterFrame = function()
{
   if(!_parent.pausedGame)
   {
      speed = _parent.char1.speed;
      this._x += speed;
      if(speed < 0)
      {
         this._xscale = charScale;
      }
      else if(speed > 0)
      {
         this._xscale = - charScale;
      }
      t += 0.1;
      this._y = by + 5 * Math.sin(t);
      arm1._rotation = arm2._rotation -= Math.abs(speed);
      arm1._rotation = arm2._rotation += (- arm1._rotation) / 4;
   }
};
