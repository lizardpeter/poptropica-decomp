function flyOut()
{
   delX = targetX - this._x;
   delY = targetY - 125 - this._y;
   this._x += delX / factor;
   this._y += delY / factor;
   this._xscale = this._yscale += (35 - this._xscale) / factor;
   if(Math.abs(delX) < 0.5 && Math.abs(delY) < 0.5)
   {
      this.onEnterFrame = holdPose;
   }
}
function holdPose()
{
   wait++;
   if(wait > 15)
   {
      this.onEnterFrame = flyIn;
   }
}
function flyIn()
{
   delX = targetX - this._x;
   delY = targetY - this._y;
   this._x += delX / factor;
   this._y += delY / factor;
   this._xscale = this._yscale += (- this._xscale) / factor;
   if(this._xscale < 1)
   {
      delete this.onEnterFrame;
      nextFrame();
   }
}
targetX = _root.giveTarget.coordinates.x - _root._x;
targetY = _root.giveTarget.coordinates.y - 50 - _root._y;
factor = 4;
wait = 0;
card.onEnterFrame = flyOut;
