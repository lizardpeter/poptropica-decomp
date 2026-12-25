this._alpha = 0;
this.onEnterFrame = function()
{
   this._alpha += 5;
   if(this._alpha >= 100)
   {
      delete this.onEnterFrame;
   }
};
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
btnStart.onRollOver = _root.useArrow;
btnStart.onRelease = function()
{
   _root.closePopup();
};
