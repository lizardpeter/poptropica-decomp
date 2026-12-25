function makeNewStar()
{
   var _loc2_;
   if(sNum % 10 == 0)
   {
      this.attachMovie("star","s" + sNum,this.getNextHighestDepth());
      _loc2_ = this["s" + sNum];
      _loc2_._x = randRange(0,60);
      _loc2_._y = randRange(0,20);
      _loc2_._xscale = _loc2_._yscale = 1;
      _loc2_.growing = true;
      _loc2_.onEnterFrame = moveStar;
   }
   sNum++;
}
function moveStar()
{
   if(this.growing)
   {
      if(this._xscale < 100)
      {
         this._xscale += 10;
         this._yscale += 10;
      }
      else
      {
         this.growing = false;
      }
   }
   else if(this._xscale > 0)
   {
      this._xscale -= 10;
      this._yscale -= 10;
   }
   else
   {
      this.removeMovieClip();
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
var sNum = 1;
this.onEnterFrame = makeNewStar;
