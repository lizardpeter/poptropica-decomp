function runOil()
{
   this.onEnterFrame = waitForDrip;
   waitTarget = randRange(30, 90);
}
function waitForDrip()
{
   wait++;
   if(wait > waitTarget)
   {
      wait = 0;
      waitTarget = randRange(30, 90);
      makeNewDrip();
   }
}
function makeNewDrip()
{
   this.attachMovie("oil", "o" + dNum, this.getNextHighestDepth());
   var _loc2_ = this["o" + dNum];
   _loc2_._x = randRange(-20, 20);
   _loc2_._xscale = _loc2_._yscale = 0;
   _loc2_.vy = 0;
   _loc2_.onEnterFrame = moveDrip;
   dNum++;
}
function moveDrip()
{
   if(this._xscale < 100)
   {
      this._xscale += 5;
      this._yscale += 5;
   }
   else
   {
      if(this._y < 122)
      {
         this._y += this.vy;
      }
      else
      {
         this.removeMovieClip();
         delete this.onEnterFrame;
      }
      this.vy++;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var dNum = 1;
var waitTarget = 0;
var wait = 0;
runOil();
