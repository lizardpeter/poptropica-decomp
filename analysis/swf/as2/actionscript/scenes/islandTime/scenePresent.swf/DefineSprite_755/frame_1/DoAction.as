speed = 0;
targetX = this._x;
leftLimit = this._x - 200;
rightLimit = this._x + 200;
onEnterFrame = function()
{
   if(Math.random() * 31 * 2 < 1)
   {
      targetX = Math.random() * (rightLimit - leftLimit) + leftLimit;
      eyeR.play();
      eyeL.play();
   }
   if(Math.abs(targetX - this._x) < 10)
   {
      speed *= 0.8;
      stop();
   }
   else if(targetX < this._x)
   {
      speed = -2;
      play();
   }
   else
   {
      speed = 2;
      play();
   }
   this._x += speed;
};
onRollOver = _root.useArrow;
onPress = function()
{
   delete onEnterFrame;
   clicks++;
   if(clicks >= 10)
   {
      gotoAndStop("explode");
   }
   else
   {
      gotoAndStop("duck");
      play();
      eyeR.play();
      eyeL.play();
   }
};
