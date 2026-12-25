function genFlames()
{
   if(Math.random() > 0.8)
   {
      return undefined;
   }
   var _loc2_ = this.duplicateMovieClip("f" + count,count++);
   _loc2_._y = 2 - 4 * Math.random();
   _loc2_._x = -1 + 2 * Math.random();
   _loc2_.targetScale = 30 + 10 * Math.random();
   _loc2_._xscale = _loc2_._yscale = 0;
   _loc2_.grow = true;
   _loc2_.vy = 0;
   _loc2_.onEnterFrame = doMove;
}
function doMove()
{
   if(this.grow == true)
   {
      this._xscale = this._yscale += 6;
      if(this._xscale >= this.targetScale)
      {
         this.grow = false;
      }
      return undefined;
   }
   this._x -= this._x / 20;
   this._xscale = this._yscale -= 2;
   this.vy -= 0.16;
   this._y += this.vy;
   if(this._xscale <= 16)
   {
      this.removeMovieClip();
   }
}
var count = 2;
flame.swapDepths(1);
flame.onEnterFrame = genFlames;
flame._visible = false;
