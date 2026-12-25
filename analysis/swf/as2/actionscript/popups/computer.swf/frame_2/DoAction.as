function moveJoystick()
{
   delX = _xmouse - baseX;
   delY = _ymouse - baseY;
   radians = Math.atan(delY / delX);
   if(delX < 0)
   {
      radians += 3.141592653589793;
   }
   dist = Math.sqrt(delX * delX + delY * delY);
   if(controlling)
   {
      if(dist > maxDist)
      {
         this._x = baseX + maxDist * Math.cos(radians);
         this._y = baseY + maxDist * Math.sin(radians);
      }
      else
      {
         this._x = _xmouse;
         this._y = _ymouse;
      }
      if(delY > 0)
      {
         this._y = baseY;
      }
   }
   else
   {
      ball._x += (startX - ball._x) / 2;
      ball._y += (startY - ball._y) / 2;
   }
   ballDelX = ball._x - baseX;
   ballDelY = ball._y - baseY;
   ballRadians = Math.atan(ballDelY / ballDelX);
   if(ballDelX < 0)
   {
      ballRadians += 3.141592653589793;
   }
   ballDist = Math.sqrt(ballDelX * ballDelX + ballDelY * ballDelY);
   stick._rotation = ballRadians * 180 / 3.141592653589793 + 90;
   stick.shape._height = ballDist;
   ball._xscale = ball._yscale = 100 + (ball._y - startY) / 2;
   game.velX = ballDelX / 5;
}
stop();
pass = "fuzzybunny";
baseX = stick._x;
baseY = stick._y;
startX = ball._x;
startY = ball._y;
maxDist = 70;
minDist = 30;
ball.onPress = function()
{
   controlling = true;
};
ball.onRelease = ball.onReleaseOutside = function()
{
   controlling = false;
};
ball.onEnterFrame = moveJoystick;
