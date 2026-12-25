function runDrops()
{
   this.onEnterFrame = makeNewDrop;
}
function makeNewDrop()
{
   var _loc2_;
   if(dNum % 20 == 0)
   {
      this.attachMovie("waterDrop","d" + dNum,this.getNextHighestDepth());
      _loc2_ = this["d" + dNum];
      _loc2_._x = randRange(-80,60);
      _loc2_._y = 0;
      _loc2_.vy = 1;
      _loc2_.onEnterFrame = moveDrop;
   }
   dNum++;
}
function moveDrop()
{
   if(this._y < 50)
   {
      this._y += this.vy;
   }
   else
   {
      this.gotoAndPlay("splash");
      delete this.onEnterFrame;
   }
   this.vy++;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var dNum = 1;
