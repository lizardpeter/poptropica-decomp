function init()
{
   plane._x = planeShadow._x = tX = startClip._x;
   plane._y = planeShadow._y = tY = startClip._y;
   this._x -= startClip._x;
   this._y -= startClip._y;
}
speed = 0;
targetSpeed = 0;
centerY = _parent.stageHeight / 2;
spacing = 20;
tX = plane._x;
tY = plane._y;
clicking = false;
wait = 0;
speedFactor = 8;
startClip = this[_root.desc];
leftLimit = -80;
rightLimit = 1450;
upLimit = -500;
downLimit = 1000;
dotWait = 0;
dotCount = 0;
init();
createEmptyMovieClip("waitClip", 0);
waitClip.onEnterFrame = function()
{
   wait++;
   if(wait > 60)
   {
      canLand = true;
      delete this.onEnterFrame;
   }
   else if(wait == 10)
   {
      clicking = true;
   }
};
onEnterFrame = function()
{
   if(clicking)
   {
      tX = _xmouse;
      tY = _ymouse;
   }
   delX = tX - plane._x;
   delY = tY - plane._y;
   distance = Math.sqrt(delX * delX + delY * delY);
   radians = Math.atan(delY / delX);
   if(delX >= 0)
   {
      radians += 3.141592653589793;
   }
   if(distance > spacing)
   {
      targetSpeed = (distance - spacing) / 10;
      plane._rotation = planeShadow._rotation = 180 * radians / 3.141592653589793;
   }
   else
   {
      targetSpeed = 0;
   }
   if(targetSpeed > 10)
   {
      targetSpeed = 10;
   }
   speed += (targetSpeed - speed) / speedFactor;
   stepX = speed * Math.cos(radians);
   stepY = speed * Math.sin(radians);
   plane._x -= stepX;
   planeShadow._x = plane._x;
   plane._y -= stepY;
   planeShadow._y = plane._y + 3 * speed;
   if(plane._x > leftLimit && plane._x < rightLimit)
   {
      this._x += (-plane._x + _parent.stageWidth / 2 - this._x) / 8;
   }
   if(plane._y > upLimit && plane._y < downLimit)
   {
      this._y += (-plane._y + _parent.stageHeight / 2 - this._y) / 8;
   }
   plane._xscale = plane._yscale = 100 + 3 * (planeShadow._y - plane._y);
   if(speed > 1)
   {
      dotWait++;
      if(dotWait > (12 - speed) / 2)
      {
         dotWait = 0;
         dotCount++;
         dot = dots.attachMovie("Dot", "dot" + dotCount, dotCount);
         dot._x = planeShadow._x;
         dot._y = planeShadow._y;
         dot._alpha = 0;
         dot.onEnterFrame = function()
         {
            this._alpha += 10;
            if(this._alpha >= 50)
            {
               this.onEnterFrame = function()
               {
                  this._alpha -= 0.5;
                  if(this._alpha <= 0)
                  {
                     this.removeMovieClip();
                  }
               };
            }
         };
      }
   }
};
