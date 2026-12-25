function startSpray()
{
   this.onEnterFrame = spray;
}
function stopSpray()
{
   delete this.onEnterFrame;
}
function spray()
{
   var _loc2_ = this.attachMovie("WaterDrop", "waterDrop" + this.getNextHighestDepth(), this.getNextHighestDepth());
   _loc2_._y = randRange(0, 2);
   _loc2_._x = randRange(-1, 1);
   _loc2_.vx = randRange(-4, 1);
   _loc2_.vy = randRange(7, 10);
   _loc2_._xscale = randRange(100, 200);
   _loc2_._yscale = _loc2_._xscale;
   _loc2_.onEnterFrame = moveDrop;
   counter++;
   if(counter > 110)
   {
      counter = 0;
      stopSpray();
   }
}
function moveDrop()
{
   this._x += this.vx;
   this._y += this.vy;
   if(this._y > 200)
   {
      this.removeMovieClip();
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var counter = 0;
