function makeNewCoin()
{
   var _loc2_;
   if(Math.random() < 0.5)
   {
      this.attachMovie("coin","c" + cNum,this.getNextHighestDepth());
      _loc2_ = this["c" + cNum];
      _loc2_.onEnterFrame = moveCoin;
      _loc2_.falling = true;
      _loc2_.vx = randRange(0,5);
      _loc2_.vy = 10;
      cNum++;
   }
   if(cNum > 60)
   {
      delete this.onEnterFrame;
   }
}
function moveCoin()
{
   if(this._y > 170)
   {
      this.falling = false;
   }
   if(this.falling)
   {
      this._y += this.vy;
      this._x += this.vx;
   }
   else
   {
      this._y -= this.vy / 2;
      this._x += this.vx;
      this._alpha -= 10;
      if(this._alpha < 10)
      {
         this.removeMovieClip();
      }
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var cNum = 1;
this.onEnterFrame = makeNewCoin;
