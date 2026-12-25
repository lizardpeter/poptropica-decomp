function runFishFood()
{
   makeNewFood();
}
function makeNewFood()
{
   for(var _loc3_ = 0; _loc3_ < 10; _loc3_++)
   {
      this.attachMovie("foodPiece", "f" + fNum, this.getNextHighestDepth());
      _loc2_ = this["f" + fNum];
      _loc2_._x = randRange(-40, 40);
      _loc2_._y = randRange(0, 10);
      _loc2_.vx = randRange(-8, -1);
      _loc2_.vyTarget = randRange(5, 10);
      _loc2_.vy = -3;
      _loc2_.onEnterFrame = moveFood;
      fNum++;
   }
}
function moveFood()
{
   if(this._y < 1300)
   {
      this._x += this.vx;
      if(this.vy < this.vyTarget)
      {
         this.vy += 0.05;
      }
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
var fNum = 0;
