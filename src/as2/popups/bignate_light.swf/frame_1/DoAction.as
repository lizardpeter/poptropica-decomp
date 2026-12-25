stop();
takeClick.onRollOver = function()
{
   _root.pointer.gotoAndStop("loading");
};
this.onEnterFrame = function()
{
   if(this._framesloaded >= this._totalframes)
   {
      nextFrame();
      delete this.onEnterFrame;
   }
};
