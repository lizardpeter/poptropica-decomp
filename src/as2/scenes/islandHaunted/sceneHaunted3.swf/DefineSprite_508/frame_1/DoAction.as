function moveBranch(b)
{
   b.dAngle = degrees - b.curAngle;
   if(b.dAngle > 10)
   {
      b.curAngle += 1;
   }
   else if(b.dAngle < -10)
   {
      b.curAngle -= 1;
   }
}
b1.startAngle = b1._rotation;
b2.startAngle = b2._rotation;
b3.startAngle = b3._rotation;
b1.curAngle = b1._rotation;
b2.curAngle = b2._rotation;
b3.curAngle = b3._rotation;
onEnterFrame = function()
{
   dx = _parent.char._x - this._x;
   dy = _parent.char._y - 50 - this._y;
   if(dx > 20 && _parent.char.dir == -1 || dx < -20 && _parent.char.dir == 1)
   {
      radians = Math.atan(dy / dx);
      if(dx >= 0)
      {
         radians += 3.141592653589793;
      }
      degrees = 180 * radians / 3.141592653589793;
      moveBranch(b1);
      moveBranch(b2);
      moveBranch(b3);
   }
   else
   {
      b1.curAngle += (b1.startAngle - b1.curAngle) / 4;
      b2.curAngle += (b2.startAngle - b2.curAngle) / 4;
      b3.curAngle += (b3.startAngle - b3.curAngle) / 4;
   }
   b1._rotation = b1.curAngle;
   b2._rotation = b2.curAngle;
   b3._rotation = b3.curAngle;
};
