function runPeppers()
{
   this.onEnterFrame = makeNewPepper;
}
function makeNewPepper()
{
   var _loc2_;
   if(pNum % 2 == 0)
   {
      this.attachMovie("pepper","p" + pNum,this.getNextHighestDepth());
      _loc2_ = this["p" + pNum];
      _loc2_._x = randRange(-60,60);
      _loc2_._y = randRange(0,10);
      _loc2_._xscale = _loc2_._yscale = 50;
      _loc2_.vx = randRange(-5,5);
      _loc2_.vy = 10;
      _loc2_.onEnterFrame = movePepper;
   }
   pNum++;
   if(pNum > 100)
   {
      pNum = 0;
      delete this.onEnterFrame;
   }
}
function movePepper()
{
   if(this._xscale < 120)
   {
      this._xscale += 5;
      this._yscale += 5;
   }
   if(this._y < 2000)
   {
      this._x += this.vx;
      this._y += this.vy;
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
var pNum = 1;
