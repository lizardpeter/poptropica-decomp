function grow()
{
   if(this._xscale < 99)
   {
      this._xscale = this._yscale += (100 - this._xscale) / 4;
   }
   else
   {
      this._xscale = this._yscale = 100;
      delete this.onEnterFrame;
   }
}
function shrink()
{
   if(this._xscale > 1)
   {
      this._xscale = this._yscale += (- this._xscale) / 4;
   }
   else
   {
      this._xscale = this._yscale = 0;
      delete this.onEnterFrame;
   }
}
stop();
bubble._xscale = bubble._yscale = 0;
bubble.onEnterFrame = grow;
