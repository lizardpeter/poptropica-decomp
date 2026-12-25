id = "hit";
funcName = "enemyHit";
hitSpin = -12;
hitVSpeed = -10;
hitSpeed = 15;
startX = this._x;
startY = this._y;
baseY = this._y;
surfaceY = 900;
speed = 0;
i = 0;
onEnterFrame = function()
{
   this._x += speed;
   if(_parent.char._x > 3060 && _parent.char._y > 540 && this._x > _parent.char._x - 50)
   {
      speed = -10;
      if(baseY - 10 > surfaceY)
      {
         baseY -= 10;
      }
      i += 0.2617993877991494;
      this._y = baseY + 4 * Math.cos(i);
      this._rotation = 2 * Math.sin(i);
   }
   else if(baseY + 10 < startY)
   {
      baseY += 10;
      this._y = baseY;
      this._rotation -= 1;
   }
   else
   {
      i = 0;
      speed = 0;
      this._x = startX;
   }
};
