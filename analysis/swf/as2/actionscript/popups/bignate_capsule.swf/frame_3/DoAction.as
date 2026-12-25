function talkWait()
{
   wait++;
   if(wait > maxWait)
   {
      wait = 0;
      nextFrame();
   }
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
wait = 0;
maxWait = 186;
onEnterFrame = talkWait;
bubble2._xscale = bubble2._yscale = bubble1._xscale = bubble1._yscale = 0;
bubble2.fld.text = "Wow, look at that pearl! That\nmust be worth a fortune! Hey,\nlet\'s sell it and split the money!";
bubble2.onEnterFrame = grow;
nate.mouth.gotoAndStop("talk");
nate._xscale = nate._yscale = jenny._xscale = jenny._yscale = 0;
nate.onEnterFrame = grow;
