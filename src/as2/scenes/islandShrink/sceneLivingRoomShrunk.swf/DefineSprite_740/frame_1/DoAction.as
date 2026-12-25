function bubOnEF()
{
   if(this._y > this.targetY)
   {
      this._y -= this.yspeed;
      this._x += this.xspeed;
      if(this._xscale < 100)
      {
         this._xscale += 10;
         this._yscale += 10;
      }
   }
   else if(this._parent._parent.filterOn)
   {
      this.yspeed = randRange(3, 6);
      this.xspeed = randRange(-3, 0);
      this._x = randRange(-65, 0);
      this._y = randRange(-15, 10);
      this._xscale = this._yscale = 10;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
b1.targetY = -60;
b2.targetY = -60;
b3.targetY = -60;
b4.targetY = -60;
b1.yspeed = randRange(3, 6);
b2.yspeed = randRange(3, 6);
b3.yspeed = randRange(3, 6);
b4.yspeed = randRange(3, 6);
b1.xspeed = randRange(-3, 0);
b2.xspeed = randRange(-3, 0);
b3.xspeed = randRange(-3, 0);
b4.xspeed = randRange(-3, 0);
b1.onEnterFrame = bubOnEF;
b2.onEnterFrame = bubOnEF;
b3.onEnterFrame = bubOnEF;
b4.onEnterFrame = bubOnEF;
