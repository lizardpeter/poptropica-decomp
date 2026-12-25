function runStars()
{
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < 30)
   {
      this.attachMovie("star","s" + sNum,this.getNextHighestDepth());
      _loc2_ = this["s" + sNum];
      _loc2_._x = randRange(-20,20);
      _loc2_._y = randRange(-20,20);
      _loc2_._xscale = _loc2_._yscale = 80;
      _loc2_.vx = randRange(-10,10);
      _loc2_.vy = randRange(-10,10);
      _loc2_.aIncrement = 2;
      _loc2_.fullSize = false;
      _loc2_.onEnterFrame = moveStar;
      sNum++;
      _loc3_ = _loc3_ + 1;
   }
}
function moveStar()
{
   if(this.fullSize)
   {
      if(this._alpha > 0)
      {
         this._xscale += this.aIncrement;
         this._yscale += this.aIncrement;
         this._x += this.vx;
         this._y += this.vy;
         this._alpha -= 2;
      }
      else
      {
         this.removeMovieClip();
         delete this.onEnterFrame;
      }
   }
   else if(this._xscale < 100)
   {
      this._xscale += this.aIncrement;
      this._yscale += this.aIncrement;
      this._x += this.vx;
      this._y += this.vy;
   }
   else
   {
      this.fullSize = true;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var sNum = 1;
