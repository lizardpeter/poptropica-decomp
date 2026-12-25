function showSay(waitTime, sayText)
{
   talking = true;
   play();
   maxWait = waitTime;
   talkyText = sayText;
}
function grow()
{
   this.sizeBubbles();
   if(this._xscale < 99)
   {
      this._xscale = this._yscale += (100 - this._xscale) / 2;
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
      this._xscale = this._yscale += (- this._xscale) / 2;
   }
   else
   {
      this._xscale = this._yscale = 0;
      delete this.onEnterFrame;
   }
}
stop();
talking = false;
