function makeDrop(dropDepth)
{
   this.attachMovie("drop", "d" + dNum, this.getNextHighestDepth());
   var _loc2_ = this["d" + dNum];
   _loc2_._x = 0;
   _loc2_._y = 0;
   _loc2_.dropDepth = dropDepth;
   _loc2_._rotation = -130;
   _loc2_.vector = [Math.cos(angle) * randRange(20, 25), Math.sin(angle) * randRange(20, 25)];
   _loc2_._xscale = _loc2_._yscale = _loc2_._alpha = randRange(50, 100);
   _loc2_.onEnterFrame = moveDrop;
   dNum++;
}
function moveDrop()
{
   if(this._y > this.dropDepth)
   {
      this.play();
   }
   else
   {
      this._x += this.vector[0] * this._xscale * 0.01;
      this._y += (this.vector[1] += 3) * this._xscale * 0.01;
      this._rotation = Math.atan2(this.vector[1], this.vector[0]) * 180 / 3.141592653589793;
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
var dNum = 0;
var toRads = 0.017453292519943295;
var angle = -130 * toRads;
