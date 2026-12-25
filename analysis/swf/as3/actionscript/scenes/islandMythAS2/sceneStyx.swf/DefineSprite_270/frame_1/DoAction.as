function genFlames()
{
   if(Math.random() < 0.5)
   {
      return undefined;
   }
   var _loc2_ = this.duplicateMovieClip("f" + count,this.getDepth() + count++);
   _loc2_._rotation = Math.random() * 180 - 90;
   _loc2_._x += Math.random() * 40 - 20;
   _loc2_.targetScale = Math.random() * 50 + 100;
   _loc2_._xscale = _loc2_._yscale = 0;
   _loc2_.shrinking = false;
   _loc2_.vy = 0;
   _loc2_.onEnterFrame = moveFlame;
}
function moveFlame()
{
   this.vy += -0.5;
   this._y += this.vy;
   this._rotation += (- this._rotation) / 8;
   this._x += (- this._x) / 20;
   if(this.shrinking)
   {
      this._xscale = this._yscale += this.vy;
      if(this._xscale < 10)
      {
         delete this.onEnterFrame;
         this.removeMovieClip();
      }
   }
   else
   {
      this._xscale = this._yscale += 20;
      if(this._xscale > this.targetScale)
      {
         this.shrinking = true;
      }
   }
}
var count = 1;
Flame1.swapDepths(1);
Flame2.swapDepths(500000);
Flame1.onEnterFrame = Flame2.onEnterFrame = genFlames;
