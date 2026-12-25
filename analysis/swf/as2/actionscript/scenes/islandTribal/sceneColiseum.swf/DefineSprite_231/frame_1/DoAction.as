function init()
{
   Flame1.onEnterFrame = Flame2.onEnterFrame = generateFlames;
   _visible = true;
   onEnterFrame = function()
   {
      _xscale = _yscale = _yscale + 5;
      if(_xscale >= 80)
      {
         delete onEnterFrame;
      }
   };
}
function generateFlames()
{
   var _loc2_;
   if(Math.random() < 0.5)
   {
      count++;
      _loc2_ = this.getDepth() + count;
      f = this.duplicateMovieClip("f" + count,_loc2_);
      f._rotation = Math.random() * 180 - 90;
      f._x += Math.random() * 40 - 20;
      f.targetScale = Math.random() * 50 + 100;
      f._xscale = f._yscale = 0;
      f.shrinking = false;
      f.vy = 0;
      f.onEnterFrame = moveFlame;
   }
}
function moveFlame()
{
   this.vy += -0.5;
   this._y += this.vy;
   this._rotation += (- this._rotation) / 8;
   this._x += (- this._x) / 20;
   if(this.shrinking)
   {
      this._xscale = this._yscale += this.vy * 1;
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
_xscale = _yscale = 0;
_visible = false;
