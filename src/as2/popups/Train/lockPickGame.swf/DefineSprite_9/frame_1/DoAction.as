function bubOnEF()
{
   if(this._y > -160)
   {
      this._y -= this.ySpeed;
      if(this._xscale < 50)
      {
         this._xscale += 10;
         this._yscale += 10;
      }
   }
   else
   {
      this._x = 0;
      this._y = 0;
      this.ySpeed = randRange(2, 4);
      this._xscale = this._yscale = 0;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
b1.targetY = randRange(-25, -45);
b2.targetY = randRange(-25, -45);
b3.targetY = randRange(-25, -45);
b4.targetY = randRange(-25, -45);
b1.ySpeed = randRange(0, 2);
b2.ySpeed = randRange(0, 2);
b3.ySpeed = randRange(0, 2);
b4.ySpeed = randRange(0, 2);
b1.xSpeed = randRange(2, 3);
b2.xSpeed = randRange(2, 3);
b3.xSpeed = randRange(2, 3);
b4.xSpeed = randRange(2, 3);
b1.alphaSpeed = randRange(0, 1);
b2.alphaSpeed = randRange(0, 1);
b3.alphaSpeed = randRange(0, 1);
b4.alphaSpeed = randRange(0, 1);
b1.onEnterFrame = bubOnEF;
b2.onEnterFrame = bubOnEF;
b3.onEnterFrame = bubOnEF;
b4.onEnterFrame = bubOnEF;
