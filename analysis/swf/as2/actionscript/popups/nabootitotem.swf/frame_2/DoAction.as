function closeGame()
{
   _root.unPauseGame();
   _root.popupClip.removeMovieClip();
}
function startTalk()
{
   bubble._visible = true;
   bubble._xscale = bubble._yscale = 0;
   bubble.fld.text = "Thank you, friend.\nNow that my power\ncrystals are restored,\nI can finally return home.";
   bubble.onEnterFrame = grow;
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
      this._visible = false;
      delete this.onEnterFrame;
   }
}
stop();
btnClose.onRelease = function()
{
   closeGame();
};
btnClose.onRollOver = _root.useArrow;
takeClick._visible = false;
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
bubble._visible = false;
