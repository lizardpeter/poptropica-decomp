function bubOnEF()
{
   if(this._y > this.targetY)
   {
      this._y -= this.speed;
      if(this._parent._parent.filterOn && this.vis == false)
      {
         this.targetY = randRange(-15, -20);
         this.speed = randRange(1, 3);
         this._x = randRange(0, 290);
         this._y = randRange(-5, 10);
         this.vis = true;
         counter = 0;
      }
   }
   else if(this._parent._parent.filterOn)
   {
      this.targetY = randRange(-15, -20);
      this.speed = randRange(1, 3);
      this._x = randRange(0, 290);
      this._y = randRange(-5, 10);
   }
   else
   {
      if(counter > 11)
      {
         this.speed = 0;
         this._y = 0;
         this.vis = false;
      }
      else
      {
         this.targetY = randRange(-15, -20);
         this.speed = randRange(1, 3);
         this._x = randRange(0, 290);
         this._y = randRange(-5, 10);
      }
      counter++;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
b1.targetY = randRange(-15, -20);
b2.targetY = randRange(-15, -20);
b3.targetY = randRange(-15, -20);
b4.targetY = randRange(-15, -20);
b1.speed = randRange(1, 3);
b2.speed = randRange(1, 3);
b3.speed = randRange(1, 3);
b4.speed = randRange(1, 3);
b1.onEnterFrame = bubOnEF;
b2.onEnterFrame = bubOnEF;
b3.onEnterFrame = bubOnEF;
b4.onEnterFrame = bubOnEF;
b1.vis = true;
b1.vis = true;
b1.vis = true;
b1.vis = true;
var counter = 0;
var counter2 = 0;
