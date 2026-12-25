function movePuff()
{
   this._y += puffSpeed;
   this._x += this.xSpeed;
   this._rotation += this.rot;
   if(this._xscale < 200)
   {
      this._xscale += 10;
      this._yscale += 10;
   }
   this._alpha -= 4;
   if(this._alpha < 1)
   {
      removeMovieClip(this);
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var counter = 0;
var puffNum = 0;
var puffSpeed = 10;
this.onEnterFrame = function()
{
   var _loc3_;
   var _loc2_;
   if(counter % 2 == 0)
   {
      _loc3_ = randRange(1,2);
      this.attachMovie("Puff" + _loc3_,"puff" + puffNum,this.getNextHighestDepth());
      _loc2_ = this["puff" + puffNum];
      _loc2_.onEnterFrame = movePuff;
      _loc2_.xSpeed = randRange(-1,1);
      _loc2_.rot = randRange(-2,2);
      _loc2_._xscale = _loc2_._yscale = 5;
      puffNum++;
   }
   counter++;
};
