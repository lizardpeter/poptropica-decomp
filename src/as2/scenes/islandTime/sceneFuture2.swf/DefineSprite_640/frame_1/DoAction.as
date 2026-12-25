speed = 0;
targetX = 300;
onEnterFrame = function()
{
   targetX = _parent.char._x + 180;
   if(this._x < targetX - 50 && speed + 1 < 8 && targetX < 1550)
   {
      speed += 1;
   }
   else if(this._x > targetX + 50 && speed - 1 > -8)
   {
      speed -= 1;
   }
   else
   {
      speed *= 0.9;
   }
   this._x += speed;
};
