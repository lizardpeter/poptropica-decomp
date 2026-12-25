stop();
bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
bg.onRollOut = _root.useArrow;
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
