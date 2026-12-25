function runFruits()
{
   running = true;
   this.onEnterFrame = makeNewFruit;
}
function makeNewFruit()
{
   var _loc2_;
   if(fNum % 2 == 0)
   {
      this.attachMovie("fruit","p" + fNum,this.getNextHighestDepth());
      _loc2_ = this["p" + fNum];
      _loc2_._x = randRange(-6,6);
      _loc2_._y = randRange(0,5);
      _loc2_.vx = randRange(-4,4);
      _loc2_.vy = 3;
      _loc2_.gotoAndStop(this.cNum);
      _loc2_._rotation = randRange(0,360);
      _loc2_.onEnterFrame = moveFruit;
   }
   fNum++;
   if(fNum > 10)
   {
      fNum = 0;
      delete this.onEnterFrame;
   }
}
function moveFruit()
{
   if(this._y < 92)
   {
      this._x += this.vx;
      this._y += this.vy;
   }
   else if(running)
   {
      this._x = randRange(-6,6);
      this._y = randRange(0,5);
      this.vx = randRange(-4,4);
      this.vy = 3;
      this._rotation = randRange(0,360);
   }
   else
   {
      this.removeMovieClip();
      delete this.onEnterFrame;
   }
   this.vy++;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var fNum = 1;
var running = false;
F;
