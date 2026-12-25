function checkLights()
{
   if(pos == lightFrame)
   {
      lightClip.gotoAndStop(2);
   }
   else
   {
      lightClip.gotoAndStop(1);
   }
   if(_parent.light1._currentframe == 2 && _parent.light2._currentframe == 2 && _parent.light3._currentframe == 2)
   {
      _parent.turnOn();
   }
   else
   {
      _parent.turnOff();
   }
}
stop();
limit = 50;
pos = 1;
targetY = 0;
checkLights();
ball.onRollOver = _root.useArrow;
ball.onPress = function()
{
   delete this.onEnterFrame;
   startDrag(this, 1, 0, 0, 0, limit);
};
ball.onRelease = ball.onReleaseOutside = function()
{
   stopDrag();
   if(this._y < limit / 3)
   {
      targetY = 0;
      pos = 1;
   }
   else if(this._y < 2 * limit / 3)
   {
      targetY = limit / 2;
      pos = 2;
   }
   else
   {
      targetY = limit;
      pos = 3;
   }
   this.onEnterFrame = function()
   {
      this._y += (targetY - this._y) / 2;
   };
   checkLights();
};
