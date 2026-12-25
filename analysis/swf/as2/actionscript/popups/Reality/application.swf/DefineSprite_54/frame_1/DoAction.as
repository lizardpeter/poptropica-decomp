function showSay(sayText)
{
   wait = 0;
   maxWait = sayText.length * 1.5 + 40;
   onEnterFrame = talkWait;
   bubble._xscale = bubble._yscale = 0;
   bubble._visible = true;
   bubble.fld.text = sayText;
   bubble.onEnterFrame = grow;
}
function talkWait()
{
   wait++;
   if(wait > maxWait)
   {
      wait = 0;
      bubble.onEnterFrame = shrink;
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
      this._visible = false;
      _parent.sayFunction();
   }
}
bubble._visible = false;
